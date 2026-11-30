
import { useEffect } from "react";
import { Profile } from "@/types/profile";
import { useToast } from "@/hooks/use-toast";
import { Button } from "@/components/ui/button";
import { useNavigate } from "react-router-dom";
import { tr } from "@/i18n/lang";

interface ProfileWarningsProps {
  profile: Profile | null;
  isLoading: boolean;
}

export default function ProfileWarnings({ profile, isLoading }: ProfileWarningsProps) {
  const { toast } = useToast();
  const navigate = useNavigate();

  // Show toasts for incomplete profile information
  useEffect(() => {
    if (!isLoading && profile) {
      const showProfileWarnings = () => {
        // 检查学校信息是否为空
        if (!profile.school || profile.school.trim() === '') {
          toast({
            variant: "destructive",
            title: tr("信息未完善", "Profile incomplete"),
            description: (
              <div className="flex flex-col gap-4">
                <p>{tr("请补充你的学校信息，顾问做规划时需要用到", "Please add your school. Your counselor needs it for planning.")}</p>
                <Button 
                  onClick={() => navigate('/student-profile')}
                  variant="secondary"
                  size="sm"
                  className="w-full bg-white hover:bg-gray-100"
                >
                  {tr("前往完善信息", "Complete profile")}
                </Button>
              </div>
            ),
            duration: null,
          });
        }
      };

      showProfileWarnings();
    }
  }, [profile, isLoading, navigate, toast]);

  return null;
}
