
import React, { useEffect, useState } from 'react';
import { Button } from "@/components/ui/button";
import { Card } from "@/components/ui/card";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import {
  Select,
  SelectContent,
  SelectItem,
  SelectTrigger,
  SelectValue,
} from "@/components/ui/select";
import { toast } from "sonner";
import { useQuery, useQueryClient } from "@tanstack/react-query";
import { supabase } from "@/integrations/supabase/client";
import { ArticleEditorProps, ArticleData } from './article-editor/types';
import FormattingToolbar from './article-editor/FormattingToolbar';
import ContentEditor from './article-editor/ContentEditor';
import { loadArticle, saveArticle } from './article-editor/articleService';
import { tr } from "@/i18n/lang";
import { useLanguage } from "@/i18n/LanguageProvider";

export default function ArticleEditor({ articleId, onSave, onCancel }: ArticleEditorProps) {
  useLanguage();
  const [title, setTitle] = useState("");
  const [content, setContent] = useState("");
  const [categoryId, setCategoryId] = useState<string>("none");
  const queryClient = useQueryClient();

  const { data: categories } = useQuery({
    queryKey: ['article-categories'],
    queryFn: async () => {
      const { data, error } = await supabase
        .from('article_categories')
        .select('*')
        .order('name');
      
      if (error) throw error;
      return data;
    }
  });

  useEffect(() => {
    const fetchArticle = async () => {
      if (articleId) {
        try {
          const data = await loadArticle(articleId);
          if (data) {
            setTitle(data.title);
            setContent(data.content);
            setCategoryId(data.category_id || "none");
          }
        } catch (error) {
          toast.error("Error loading article");
        }
      }
    };

    fetchArticle();
  }, [articleId]);

  const execCommand = (command: string, value: string = '') => {
    document.execCommand(command, false, value);
  };

  const handleSave = async (e: React.FormEvent) => {
    e.preventDefault();
    
    if (!title.trim() || !content.trim()) {
      toast.error("Please fill in all fields");
      return;
    }

    const articleData: ArticleData = {
      title,
      content,
      category_id: categoryId === "none" ? undefined : categoryId,
      updated_at: new Date().toISOString()
    };

    try {
      await saveArticle(articleId, articleData);
      // Invalidate the articles query to trigger a refetch
      queryClient.invalidateQueries({ queryKey: ['admin-articles'] });
      toast.success(articleId ? "Article updated successfully" : "Article created successfully");
      if (onSave) {
        onSave(articleData);
      }
    } catch (error) {
      console.error("Error saving article:", error);
      if (error instanceof Error) {
        toast.error(error.message);
      } else {
        toast.error("Error saving article");
      }
    }
  };

  return (
    <form onSubmit={handleSave} className="space-y-4">
      <Card className="p-4">
        <div className="space-y-4">
          <div>
            <Label htmlFor="title">{tr("标题", "Title")}</Label>
            <Input
              id="title"
              value={title}
              onChange={(e) => setTitle(e.target.value)}
              placeholder={tr("文章标题", "Article title")}
            />
          </div>

          <div>
            <Label htmlFor="category">{tr("分类", "Category")}</Label>
            <Select value={categoryId} onValueChange={setCategoryId}>
              <SelectTrigger>
                <SelectValue placeholder={tr("选择分类", "Choose a category")} />
              </SelectTrigger>
              <SelectContent>
                <SelectItem value="none">{tr("无分类", "No category")}</SelectItem>
                {categories?.map((category) => (
                  <SelectItem key={category.id} value={category.id}>
                    {category.name}
                  </SelectItem>
                ))}
              </SelectContent>
            </Select>
          </div>

          <FormattingToolbar onExecCommand={execCommand} />
          <ContentEditor content={content} onChange={setContent} />
        </div>
      </Card>
      
      <div className="sticky bottom-0 bg-white p-4 border-t border-gray-200 flex justify-end gap-2 mt-4">
        {onCancel && (
          <Button type="button" variant="outline" onClick={onCancel}>
            {tr("取消", "Cancel")}
          </Button>
        )}
        <Button type="submit">
          {articleId ? tr("更新文章", "Update article") : tr("创建文章", "Create article")}
        </Button>
      </div>
    </form>
  );
}

