import { toast } from "sonner";
import { handleDomainVerificationError, handleApiKeyError } from "./errorHandlers";
import { tr } from "@/i18n/lang";

/**
 * Processes Edge Function response
 */
export const processResponse = (data: any): { message: string, type: "success" | "error" | "warning" | "info" } => {
  // Handle errors returned by Edge Function
  if (data.error || (typeof data === 'string' && data.includes('error'))) {
    console.error("Edge Function returned an error:", data);
    
    // Try to parse error info
    let errorInfo = data;
    if (typeof data === 'string') {
      try {
        errorInfo = JSON.parse(data);
      } catch (e) {
        // If parsing fails, keep original
      }
    }
    
    // Check for specific error types
    const domainError = handleDomainVerificationError(errorInfo);
    if (domainError) return { message: domainError, type: "error" };
    
    const apiKeyError = handleApiKeyError(errorInfo);
    if (apiKeyError) return { message: apiKeyError, type: "error" };
    
    // Generic error message
    console.error("Reminder failed:", errorInfo);
    return { message: tr("提醒邮件没能发出，请稍后再试。如果一直不行，请联系网站管理员。", "The reminder email couldn't be sent. Please try again later, or contact the site administrator if it keeps failing."), type: "error" };
  }
  
  // Handle warnings
  if (data.warning) {
    return { 
      message: tr(
        `${data.warning}（学生邮箱：${data.studentEmail || "未填写"}；顾问邮箱：${data.counselorEmail || "未填写"}）`,
        `No valid recipient email found (student: ${data.studentEmail || "not set"}; counselor: ${data.counselorEmail || "not set"})`,
      ),
      type: "warning" 
    };
  }
  
  // Handle success
  if (data.success) {
    const message = data.sentTo?.length
      ? tr(`提醒邮件已发送（已发送给：${data.sentTo.join("、")}）`, `Reminder sent to ${data.sentTo.join(", ")}`)
      : tr(String(data.message ?? "提醒邮件已发送"), "Reminder sent");
    
    // Handle partial errors
    if (data.errors && data.errors.length > 0) {
      setTimeout(() => {
        console.error("Some reminders failed:", data.errors);
        toast.warning(tr("有部分提醒邮件没能发出，请稍后再试。", "Some reminder emails couldn't be sent. Please try again later."));
      }, 1000);
    }
    
    return { message, type: "success" };
  } 
  
  // Handle empty todos case
  if (data.message === "No uncompleted todos to remind about") {
    return { message: tr("这位学生没有未完成的待办，不需要提醒。", "This student has no open to-dos, so no reminder is needed."), type: "info" };
  }
  
  // Fallback for unexpected responses
  console.warn("Unexpected reminder response:", data);
  return { message: tr("提醒已处理，但没能确认是否发送成功。", "The reminder was processed, but we couldn't confirm it was sent."), type: "warning" };
};

/**
 * Displays toast based on response type
 */
export const showResponseToast = (response: { message: string, type: "success" | "error" | "warning" | "info" }, toastId?: string) => {
  if (toastId) {
    toast.dismiss(toastId);
  }
  
  switch (response.type) {
    case "success":
      toast.success(response.message);
      break;
    case "error":
      toast.error(response.message);
      break;
    case "warning":
      toast.warning(response.message);
      break;
    case "info":
      toast.info(response.message);
      break;
  }
};
