
import { Article } from "@/types/article";
import { tr } from "@/i18n/lang";
import {
  Sheet,
  SheetContent,
  SheetHeader,
  SheetTitle,
} from "@/components/ui/sheet";
import ArticleEditor from "../ArticleEditor";
import { useLanguage } from "@/i18n/LanguageProvider";

interface ArticleEditorSheetProps {
  isOpen: boolean;
  onOpenChange: (open: boolean) => void;
  selectedArticle: Article | null;
  onClose: () => void;
}

export default function ArticleEditorSheet({
  isOpen,
  onOpenChange,
  selectedArticle,
  onClose,
}: ArticleEditorSheetProps) {
  useLanguage();
  return (
    <Sheet open={isOpen} onOpenChange={onOpenChange}>
      <SheetContent 
        className="w-[80%] sm:max-w-[600px]"
        style={{ 
          maxHeight: '100vh',
          overflow: 'hidden',
          display: 'flex',
          flexDirection: 'column',
          padding: '20px',
        }}
      >
        <SheetHeader className="mb-4">
          <SheetTitle>{selectedArticle ? tr('编辑文章', 'Edit article') : tr('新建文章', 'New article')}</SheetTitle>
        </SheetHeader>
        
        <div 
          className="flex-1 overflow-y-auto"
          style={{
            marginBottom: '20px',
          }}
        >
          <ArticleEditor
            articleId={selectedArticle?.id}
            onSave={onClose}
            onCancel={onClose}
          />
        </div>
      </SheetContent>
    </Sheet>
  );
}
