import { useMutation, useQueryClient } from "@tanstack/react-query";
import { supabase } from "@/integrations/supabase/client";
import { toast } from "sonner";
import { tr } from "@/i18n/lang";

export const useUpdateUserTypeMutation = () => {
  const queryClient = useQueryClient();

  return useMutation({
    mutationFn: async ({ userId, newType }: { userId: string; newType: string }) => {
      console.log("Updating user type:", userId, newType);
      const { error } = await supabase
        .from('profiles')
        .update({ user_type: newType })
        .eq('id', userId);
      if (error) throw error;
    },
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: ['admin-users'] });
      toast.success(tr("用户身份已更新", "User role updated"));
    },
    onError: (error) => {
      console.error("Error updating user type:", error);
      toast.error(tr("更新用户身份失败", "Couldn't update the user role"));
    },
  });
};