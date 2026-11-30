import { useNavigate } from "react-router-dom";
import { useEffect } from "react";
import { useProfile } from "@/hooks/useProfile";
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs";
import { Button } from "@/components/ui/button";
import { LogOut } from "lucide-react";
import UserManagement from "@/components/admin/UserManagement";
import InterviewBankAdmin from "@/features/mock-interview/admin/InterviewBankAdmin";

import ArticleManagement from "@/components/admin/ArticleManagement";
import PlatformUpdateManagement from "@/components/admin/PlatformUpdateManagement";
import CollegeEvaluationManagement from "@/components/admin/college-evaluation/CollegeEvaluationManagement";
import StudentTodoManagement from "@/components/admin/StudentTodoManagement";
import ResumeManagement from "@/components/admin/resume/ResumeManagement";

import { supabase } from "@/integrations/supabase/client";
import { toast } from "sonner";
import { tr } from "@/i18n/lang";
import { useLanguage } from "@/i18n/LanguageProvider";

export default function AdminDashboard() {
  useLanguage();
  const navigate = useNavigate();
  const { profile, isLoading } = useProfile();

  useEffect(() => {
    if (!isLoading && profile && profile.user_type !== 'admin') {
      navigate('/');
    }
  }, [profile, isLoading, navigate]);

  const handleLogout = async () => {
    try {
      const { error } = await supabase.auth.signOut();
      if (error) {
        console.error("Error logging out:", error);
        toast.error(tr("登出失败", "Couldn't sign out"));
      } else {
        toast.success(tr("成功登出系统", "Signed out"));
        navigate("/");
      }
    } catch (error) {
      console.error("Unexpected error during logout:", error);
      toast.error(tr("登出时发生错误", "Something went wrong while signing out"));
    }
  };

  if (isLoading) {
    return (
      <div className="flex items-center justify-center min-h-screen">
        <div className="animate-spin rounded-full h-8 w-8 border-b-2 border-primary"></div>
      </div>
    );
  }

  if (!profile || profile.user_type !== 'admin') {
    return null;
  }

  return (
    <div className="container mx-auto px-4 py-6">
      <div className="flex justify-between items-center mb-6">
        <h1 className="text-3xl font-bold">Admin Dashboard</h1>
        <Button 
          onClick={handleLogout} 
          variant="outline"
          className="gap-2"
        >
          <LogOut className="h-4 w-4" />
          {tr("登出", "Sign out")}
        </Button>
      </div>
      <Tabs defaultValue="users" className="space-y-6">
        <TabsList className="flex-wrap h-auto">
          <TabsTrigger value="users">Users</TabsTrigger>
          <TabsTrigger value="student-todos">Student Todos</TabsTrigger>
          <TabsTrigger value="resume">Resume</TabsTrigger>
          <TabsTrigger value="question-banks">Mock Interview</TabsTrigger>
          
          <TabsTrigger value="articles">Articles</TabsTrigger>
          <TabsTrigger value="platform-updates">Platform Updates</TabsTrigger>
          <TabsTrigger value="college-evaluations">College Evaluations</TabsTrigger>
          
        </TabsList>

        <TabsContent value="users" className="space-y-4">
          <UserManagement />
        </TabsContent>

        <TabsContent value="student-todos" className="space-y-4">
          <StudentTodoManagement />
        </TabsContent>

        <TabsContent value="resume" className="space-y-4">
          <ResumeManagement />
        </TabsContent>

        <TabsContent value="question-banks" className="space-y-4">
          <InterviewBankAdmin />
        </TabsContent>


        <TabsContent value="articles" className="space-y-4">
          <ArticleManagement />
        </TabsContent>

        <TabsContent value="platform-updates" className="space-y-4">
          <PlatformUpdateManagement />
        </TabsContent>

        <TabsContent value="college-evaluations" className="space-y-4">
          <CollegeEvaluationManagement />
        </TabsContent>

      </Tabs>
    </div>
  );
}
