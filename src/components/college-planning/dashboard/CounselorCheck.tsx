
import { useEffect } from "react";
import { useQuery } from "@tanstack/react-query";
import { supabase } from "@/integrations/supabase/client";
import { useToast } from "@/hooks/use-toast";
import { Button } from "@/components/ui/button";
import { useNavigate } from "react-router-dom";
import { tr } from "@/i18n/lang";

interface CounselorCheckProps {
  studentId: string;
  onCounselorCheck: (counselorRelationship: any) => void;
}

export default function CounselorCheck({ studentId, onCounselorCheck }: CounselorCheckProps) {
  const { toast } = useToast();
  const navigate = useNavigate(); // Initialize the navigate function from useNavigate hook
  
  const { data: counselorRelationship, isSuccess: isCounselorCheckComplete } = useQuery({
    queryKey: ["counselor-relationship", studentId],
    queryFn: async () => {
      console.log("Fetching counselor relationship for student:", studentId);
      const { data, error } = await supabase
        .from("counselor_student_relationships")
        .select(`
          counselor_id,
          counselor:profiles!counselor_student_relationships_counselor_profiles_fkey(
            full_name
          )
        `)
        .eq("student_id", studentId)
        .maybeSingle();

      if (error) {
        console.error("Error fetching counselor relationship:", error);
        return null;
      }
      console.log("Counselor relationship data:", data);
      return data;
    },
    enabled: !!studentId,
  });

  // Show toast for missing counselor relationship
  useEffect(() => {
    if (isCounselorCheckComplete) {
      onCounselorCheck(counselorRelationship);
      
      if (!counselorRelationship) {
        toast({
          variant: "destructive",
          title: tr("还没有关联顾问", "No counselor yet"),
          description: (
            <div className="flex flex-col gap-4">
              <p>{tr("你还没有关联顾问，关联后才能获得顾问的规划和跟进", "You haven't linked a counselor yet. Link one to get their planning and follow-up.")}</p>
              <Button 
                onClick={() => navigate('/student-profile')}
                variant="secondary"
                size="sm"
                className="w-full bg-white hover:bg-gray-100"
              >
                {tr("去主页选择我的顾问", "Choose my counselor")}
              </Button>
            </div>
          ),
          duration: null,
        });
      }
    }
  }, [counselorRelationship, isCounselorCheckComplete, onCounselorCheck, toast, navigate]);

  return null;
}
