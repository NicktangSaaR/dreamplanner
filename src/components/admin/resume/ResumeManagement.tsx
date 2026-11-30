import { useState } from "react";
import { useQuery, useMutation, useQueryClient } from "@tanstack/react-query";
import { supabase } from "@/integrations/supabase/client";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { Button } from "@/components/ui/button";
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from "@/components/ui/select";
import { Textarea } from "@/components/ui/textarea";
import { Input } from "@/components/ui/input";
import { Badge } from "@/components/ui/badge";
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table";
import { Dialog, DialogContent, DialogHeader, DialogTitle, DialogTrigger } from "@/components/ui/dialog";
import { toast } from "sonner";
import { Send, Eye, FileText, Calendar, Mail, Copy, Link } from "lucide-react";
import { format } from "date-fns";
import { ResumeRequest } from "./types";
import ResumePreviewDialog from "./ResumePreviewDialog";
import { tr } from "@/i18n/lang";
import { useLanguage } from "@/i18n/LanguageProvider";

export default function ResumeManagement() {
  useLanguage();
  const [selectedStudentId, setSelectedStudentId] = useState<string>("");
  const [message, setMessage] = useState("");
  const [dueDate, setDueDate] = useState("");
  const [isDialogOpen, setIsDialogOpen] = useState(false);
  const [previewRequest, setPreviewRequest] = useState<ResumeRequest | null>(null);
  const queryClient = useQueryClient();

  // Fetch all students
  const { data: students = [] } = useQuery({
    queryKey: ["students-for-resume"],
    queryFn: async () => {
      const { data, error } = await supabase
        .from("profiles")
        .select("id, full_name, email")
        .eq("user_type", "student")
        .order("full_name");
      if (error) throw error;
      return data;
    },
  });

  // Fetch resume requests
  const { data: requests = [], isLoading } = useQuery({
    queryKey: ["resume-requests"],
    queryFn: async () => {
      const { data, error } = await supabase
        .from("resume_requests")
        .select("*")
        .order("created_at", { ascending: false });
      if (error) throw error;
      
      // Fetch student info for each request
      const studentIds = [...new Set(data.map(r => r.student_id))];
      const { data: studentData } = await supabase
        .from("profiles")
        .select("id, full_name, email")
        .in("id", studentIds);
      
      const studentMap = new Map(studentData?.map(s => [s.id, s]) || []);
      
      return data.map(r => ({
        ...r,
        student: studentMap.get(r.student_id),
      })) as (ResumeRequest & { public_token?: string })[];
    },
  });

  // Send resume request mutation
  const sendRequestMutation = useMutation({
    mutationFn: async () => {
      const { data: userData } = await supabase.auth.getUser();
      if (!userData.user) throw new Error(tr("未登录", "Not signed in"));
      
      const { error } = await supabase
        .from("resume_requests")
        .insert({
          student_id: selectedStudentId,
          admin_id: userData.user.id,
          message: message || null,
          due_date: dueDate || null,
        });
      if (error) throw error;
    },
    onSuccess: () => {
      toast.success(tr("简历信息表请求已发送", "Resume form request sent"));
      queryClient.invalidateQueries({ queryKey: ["resume-requests"] });
      setSelectedStudentId("");
      setMessage("");
      setDueDate("");
      setIsDialogOpen(false);
    },
    onError: (error) => {
      toast.error(tr("发送请求失败: ", "Couldn't send the request: ") + error.message);
    },
  });

  // Send email notification mutation
  const sendEmailMutation = useMutation({
    mutationFn: async (request: ResumeRequest & { public_token?: string }) => {
      // Use production URL to ensure the link works after email is received
      // window.location.origin may be a preview URL that expires
      const productionUrl = "https://dreamplanner.lovable.app";
      const formUrl = `${productionUrl}/resume-form?token=${request.public_token}`;
      
      const emailHtml = `
<div style="font-family: 'Microsoft YaHei', Arial, sans-serif; max-width: 600px; margin: 0 auto; padding: 20px; background-color: #f9fafb;">
  <div style="background-color: #ffffff; border-radius: 12px; padding: 32px; box-shadow: 0 2px 8px rgba(0,0,0,0.08);">
    <div style="text-align: center; margin-bottom: 24px;">
      <h1 style="color: #1a1a2e; font-size: 24px; margin: 0;">📋 简历信息收集邀请</h1>
    </div>
    
    <p style="color: #374151; font-size: 16px; line-height: 1.6;">
      您好 <strong>${request.student?.full_name}</strong>，
    </p>
    
    <p style="color: #374151; font-size: 16px; line-height: 1.6;">
      我们诚邀您填写简历信息表，以便为您生成专业的个人简历。您可以选择以下任一方式提交：
    </p>
    
    <div style="background-color: #f0f9ff; border-left: 4px solid #3b82f6; padding: 16px; margin: 20px 0; border-radius: 0 8px 8px 0;">
      <p style="color: #1e40af; font-weight: 600; margin: 0 0 8px 0;">方式一：在线填写表单</p>
      <p style="color: #374151; margin: 0 0 12px 0; font-size: 14px;">点击下方按钮，直接在线填写您的教育背景、工作经历、课外活动等信息。</p>
      <a href="${formUrl}" style="display: inline-block; background: linear-gradient(135deg, #3b82f6 0%, #2563eb 100%); color: white; text-decoration: none; padding: 12px 24px; border-radius: 8px; font-weight: 600; font-size: 14px;">
        📝 立即填写表单
      </a>
    </div>
    
    <div style="background-color: #f0fdf4; border-left: 4px solid #22c55e; padding: 16px; margin: 20px 0; border-radius: 0 8px 8px 0;">
      <p style="color: #166534; font-weight: 600; margin: 0 0 8px 0;">方式二：上传现有简历</p>
      <p style="color: #374151; margin: 0; font-size: 14px;">如果您已有现成的简历文件（PDF、Word等），也可以在表单页面直接上传。</p>
    </div>
    
    ${request.message ? `
    <div style="background-color: #fef3c7; border-radius: 8px; padding: 12px 16px; margin: 16px 0;">
      <p style="color: #92400e; margin: 0; font-size: 14px;">
        <strong>备注：</strong>${request.message}
      </p>
    </div>
    ` : ''}
    
    ${request.due_date ? `
    <p style="color: #dc2626; font-size: 14px; font-weight: 500;">
      ⏰ 截止日期：${format(new Date(request.due_date), "yyyy年MM月dd日")}
    </p>
    ` : ''}
    
    <hr style="border: none; border-top: 1px solid #e5e7eb; margin: 24px 0;" />
    
    <p style="color: #6b7280; font-size: 12px; text-align: center; margin: 0;">
      如有任何问题，请联系您的顾问。<br/>
      此邮件由 DreamPlanner 系统自动发送
    </p>
  </div>
</div>
      `.trim();
      
      const { data, error } = await supabase.functions.invoke("send-invitation", {
        body: {
          email: request.student?.email,
          subject: "请填写简历信息表 - DreamPlanner",
          content: emailHtml,
          isHtml: true,
        },
      });
      if (error) throw error;
      return data;
    },
    onSuccess: (data: any) => {
      const id = data?.data?.id ?? data?.id;
      toast.success(id ? tr(`邮件已提交至发送服务（ID: ${id}）`, `Email queued (ID: ${id})`) : tr("邮件通知已发送", "Email sent"));
    },
    onError: () => {
      toast.error(tr("发送邮件失败", "Couldn't send the email"));
    },
  });

  const getStatusBadge = (status: string) => {
    const statusConfig: Record<string, { label: string; variant: "default" | "secondary" | "outline" | "destructive" }> = {
      pending: { label: tr("待填写", "To fill in"), variant: "secondary" },
      submitted: { label: tr("已提交", "Submitted"), variant: "outline" },
      generated: { label: tr("已生成", "Generated"), variant: "default" },
      completed: { label: tr("已完成", "Completed"), variant: "default" },
    };
    const config = statusConfig[status] || { label: status, variant: "secondary" };
    return <Badge variant={config.variant}>{config.label}</Badge>;
  };

  return (
    <div className="space-y-6">
      <Card>
        <CardHeader>
          <CardTitle className="flex items-center gap-2">
            <FileText className="h-5 w-5" />
            {tr("简历生成管理", "Resumes")}
          </CardTitle>
          <CardDescription>
            {tr("向学生推送简历信息收集表，收集完成后使用AI生成专业简历", "Send students the resume form, then use AI to create a professional resume")}
          </CardDescription>
        </CardHeader>
        <CardContent>
          <Dialog open={isDialogOpen} onOpenChange={setIsDialogOpen}>
            <DialogTrigger asChild>
              <Button>
                <Send className="mr-2 h-4 w-4" />
                {tr("发送新请求", "New request")}
              </Button>
            </DialogTrigger>
            <DialogContent>
              <DialogHeader>
                <DialogTitle>{tr("发送简历信息收集请求", "Send resume form request")}</DialogTitle>
              </DialogHeader>
              <div className="space-y-4 py-4">
                <div className="space-y-2">
                  <label className="text-sm font-medium">{tr("选择学生", "Student")}</label>
                  <Select value={selectedStudentId} onValueChange={setSelectedStudentId}>
                    <SelectTrigger>
                      <SelectValue placeholder={tr("选择一个学生", "Choose a student")} />
                    </SelectTrigger>
                    <SelectContent>
                      {students.map((student) => (
                        <SelectItem key={student.id} value={student.id}>
                          {student.full_name} ({student.email})
                        </SelectItem>
                      ))}
                    </SelectContent>
                  </Select>
                </div>
                <div className="space-y-2">
                  <label className="text-sm font-medium">{tr("截止日期（可选）", "Due date (optional)")}</label>
                  <Input
                    type="date"
                    value={dueDate}
                    onChange={(e) => setDueDate(e.target.value)}
                  />
                </div>
                <div className="space-y-2">
                  <label className="text-sm font-medium">{tr("备注信息（可选）", "Note (optional)")}</label>
                  <Textarea
                    value={message}
                    onChange={(e) => setMessage(e.target.value)}
                    placeholder={tr("添加给学生的备注信息...", "Add a note for the student...")}
                    rows={3}
                  />
                </div>
                <Button
                  className="w-full"
                  onClick={() => sendRequestMutation.mutate()}
                  disabled={!selectedStudentId || sendRequestMutation.isPending}
                >
                  {sendRequestMutation.isPending ? tr("发送中...", "Sending...") : tr("发送请求", "Send request")}
                </Button>
              </div>
            </DialogContent>
          </Dialog>
        </CardContent>
      </Card>

      <Card>
        <CardHeader>
          <CardTitle>{tr("请求列表", "Requests")}</CardTitle>
        </CardHeader>
        <CardContent>
          {isLoading ? (
            <div className="text-center py-8 text-muted-foreground">{tr("加载中...", "Loading...")}</div>
          ) : requests.length === 0 ? (
            <div className="text-center py-8 text-muted-foreground">{tr("暂无请求记录", "No requests yet")}</div>
          ) : (
            <Table>
              <TableHeader>
                <TableRow>
                  <TableHead>{tr("学生", "Student")}</TableHead>
                  <TableHead>{tr("状态", "Status")}</TableHead>
                  <TableHead>{tr("截止日期", "Due date")}</TableHead>
                  <TableHead>{tr("创建时间", "Created")}</TableHead>
                  <TableHead>{tr("操作", "Actions")}</TableHead>
                </TableRow>
              </TableHeader>
              <TableBody>
                {requests.map((request) => (
                  <TableRow key={request.id}>
                    <TableCell>
                      <div>
                        <div className="font-medium">{request.student?.full_name || tr("未知", "Unknown")}</div>
                        <div className="text-sm text-muted-foreground">{request.student?.email}</div>
                      </div>
                    </TableCell>
                    <TableCell>{getStatusBadge(request.status)}</TableCell>
                    <TableCell>
                      {request.due_date ? (
                        <div className="flex items-center gap-1">
                          <Calendar className="h-4 w-4" />
                          {format(new Date(request.due_date), "yyyy-MM-dd")}
                        </div>
                      ) : (
                        <span className="text-muted-foreground">-</span>
                      )}
                    </TableCell>
                    <TableCell>{format(new Date(request.created_at), "yyyy-MM-dd HH:mm")}</TableCell>
                    <TableCell>
                      <div className="flex gap-2">
                        <Button
                          size="sm"
                          variant="outline"
                          onClick={() => {
                            const productionUrl = "https://dreamplanner.lovable.app";
                            const formUrl = `${productionUrl}/resume-form?token=${(request as any).public_token}`;
                            navigator.clipboard.writeText(formUrl);
                            toast.success(tr("链接已复制到剪贴板", "Link copied"));
                          }}
                          title={tr("复制表单链接", "Copy form link")}
                        >
                          <Copy className="h-4 w-4" />
                        </Button>
                        <Button
                          size="sm"
                          variant="outline"
                          onClick={() => sendEmailMutation.mutate(request as any)}
                          disabled={sendEmailMutation.isPending}
                          title={tr("发送邮件通知", "Send email")}
                        >
                          <Mail className="h-4 w-4" />
                        </Button>
                        {(request.status === 'submitted' || request.status === 'generated' || request.status === 'completed') && (
                          <Button
                            size="sm"
                            variant="outline"
                            onClick={() => setPreviewRequest(request)}
                            title={tr("查看提交内容", "View submission")}
                          >
                            <Eye className="h-4 w-4" />
                          </Button>
                        )}
                      </div>
                    </TableCell>
                  </TableRow>
                ))}
              </TableBody>
            </Table>
          )}
        </CardContent>
      </Card>

      {previewRequest && (
        <ResumePreviewDialog
          request={previewRequest}
          open={!!previewRequest}
          onOpenChange={(open) => !open && setPreviewRequest(null)}
        />
      )}
    </div>
  );
}
