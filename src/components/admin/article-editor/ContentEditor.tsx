
import React from 'react';
import ReactQuill from 'react-quill';
import 'react-quill/dist/quill.snow.css';
import { Label } from "@/components/ui/label";
import { tr } from "@/i18n/lang";
import { useLanguage } from "@/i18n/LanguageProvider";

interface ContentEditorProps {
  content: string;
  onChange: (content: string) => void;
}

export default function ContentEditor({ content, onChange }: ContentEditorProps) {
  useLanguage();
  const modules = {
    toolbar: [
      [{ 'header': [1, 2, 3, 4, 5, 6, false] }],
      ['bold', 'italic', 'underline', 'strike'],
      [{ 'color': [] }, { 'background': [] }],
      [{ 'align': [] }],
      [{ 'list': 'ordered'}, { 'list': 'bullet' }],
      ['link', 'image'],
      ['clean']
    ],
  };

  const formats = [
    'header',
    'bold', 'italic', 'underline', 'strike',
    'color', 'background',
    'align',
    'list', 'bullet',
    'link', 'image'
  ];

  return (
    <div>
      <Label htmlFor="content">{tr("内容", "Content")}</Label>
      <ReactQuill
        id="content"
        theme="snow"
        value={content}
        onChange={onChange}
        modules={modules}
        formats={formats}
        style={{ height: '300px', marginBottom: '30px' }}
      />
    </div>
  );
}
