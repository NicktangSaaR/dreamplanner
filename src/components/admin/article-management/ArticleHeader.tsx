
import { Button } from "@/components/ui/button";
import { Plus } from "lucide-react";
import { tr } from "@/i18n/lang";
import { useLanguage } from "@/i18n/LanguageProvider";

interface ArticleHeaderProps {
  onNew: () => void;
}

export default function ArticleHeader({ onNew }: ArticleHeaderProps) {
  useLanguage();
  return (
    <div className="flex justify-between items-center">
      <h2 className="text-2xl font-bold">{tr("文章管理", "Articles")}</h2>
      <Button onClick={onNew}>
        <Plus className="h-4 w-4 mr-2" />
        {tr("新建文章", "New article")}
      </Button>
    </div>
  );
}
