
import { useState } from "react";
import { Button } from "@/components/ui/button";
import { Label } from "@/components/ui/label";
import { Input } from "@/components/ui/input";
import { Loader2 } from "lucide-react";
import { supabase } from "@/integrations/supabase/client";
import { toast } from "sonner";
import { tr } from "@/i18n/lang";
import { useLanguage } from "@/i18n/LanguageProvider";

interface InviteStudentFormProps {
  counselorId: string;
  onSuccess: () => void;
}

export default function InviteStudentForm({ counselorId, onSuccess }: InviteStudentFormProps) {
  const { lang } = useLanguage();
  const [email, setEmail] = useState("");
  const [isInviting, setIsInviting] = useState(false);

  const handleInviteStudent = async () => {
    try {
      setIsInviting(true);
      console.log("Inviting student with email:", email);

      // First check if a valid invitation already exists
      const { data: existingInvitation, error: checkError } = await supabase
        .from('student_invitations')
        .select('*')
        .eq('email', email)
        .eq('counselor_id', counselorId)
        .is('used_at', null)
        .gt('expires_at', new Date().toISOString())
        .maybeSingle();

      if (checkError) {
        console.error("Error checking existing invitation:", checkError);
        toast.error("Failed to check existing invitations. Please try again.");
        return;
      }

      if (existingInvitation) {
        const expirationDate = new Date(existingInvitation.expires_at);
        const remainingTime = Math.ceil((expirationDate.getTime() - new Date().getTime()) / 1000);
        toast.error(tr(`刚刚已经给这个邮箱发过邀请，请 ${remainingTime} 秒后再试。`, `An invitation was just sent to this email. Please try again in ${remainingTime} seconds.`));
        return;
      }

      // Check if the email is already registered in the system
      const { data: userProfile } = await supabase
        .from('profiles')
        .select('id')
        .eq('email', email)
        .maybeSingle();

      if (userProfile) {
        toast.error(tr("这个邮箱已经注册过了。请让学生登录后，在主页点「选择我的顾问」选择你。", "This email is already registered. Ask the student to sign in and choose you under \"Choose my counselor\" on their home page."));
        return;
      }

      const token = Math.random().toString(36).substring(2);

      const { error: invitationError } = await supabase
        .from('student_invitations')
        .insert({
          counselor_id: counselorId,
          email,
          token
        });

      if (invitationError) {
        console.error("Error creating invitation:", invitationError);
        toast.error(tr("没能发送邀请，请稍后再试。", "Couldn't send the invitation. Please try again later."));
        return;
      }

      const { error: emailError } = await supabase.functions.invoke('send-invitation', {
        body: { 
          email, 
          token,
          expirationDate: new Date(Date.now() + 60000).toISOString() // only marks this as an invitation email
        }
      });

      if (emailError) {
        console.error("Error sending invitation email:", emailError);
        toast.error(tr("邀请邮件没能发出，请稍后再试。", "The invitation email couldn't be sent. Please try again later."));
        return;
      }

      toast.success(tr("邀请邮件已发送。学生注册后，在主页选择你作为顾问就完成关联。", "Invitation sent. Once the student signs up and chooses you as their counselor on their home page, you'll be linked."));
      setEmail("");
      onSuccess();
    } catch (error) {
      console.error("Error inviting student:", error);
      toast.error(tr("出了点问题，请稍后再试。", "Something went wrong. Please try again later."));
    } finally {
      setIsInviting(false);
    }
  };

  const zh = lang === "zh";
  return (
    <div className="space-y-4 py-4">
      <div className="space-y-2">
        <Label htmlFor="email">{zh ? "学生邮箱" : "Student email"}</Label>
        <Input
          id="email"
          type="email"
          placeholder="student@example.com"
          value={email}
          onChange={(e) => setEmail(e.target.value)}
        />
      </div>
      <Button 
        onClick={handleInviteStudent} 
        disabled={isInviting || !email}
        className="w-full"
      >
        {isInviting ? (
          <>
            <Loader2 className="mr-2 h-4 w-4 animate-spin" />
            {zh ? "正在发送邀请..." : "Sending invitation..."}
          </>
        ) : (
          zh ? "发送邀请" : "Send invitation"
        )}
      </Button>
    </div>
  );
}
