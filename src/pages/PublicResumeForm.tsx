import { useState, useEffect, useRef } from "react";
import { useSearchParams } from "react-router-dom";
import { useQuery, useMutation } from "@tanstack/react-query";
import { supabase } from "@/integrations/supabase/client";
import type { Json } from "@/integrations/supabase/types";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Textarea } from "@/components/ui/textarea";
import { Label } from "@/components/ui/label";
import { Badge } from "@/components/ui/badge";
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs";
import { toast } from "sonner";
import { Save, Plus, Trash2, FileText, Calendar, CheckCircle, AlertCircle, Upload, File } from "lucide-react";
import { format } from "date-fns";
import { ResumeData, Education, WorkExperience, Activity, Award } from "@/components/admin/resume/types";
import { tr } from "@/i18n/lang";
import { useLanguage } from "@/i18n/LanguageProvider";

export default function PublicResumeForm() {
  useLanguage();
  const [searchParams] = useSearchParams();
  const token = searchParams.get("token");
  const fileInputRef = useRef<HTMLInputElement>(null);
  
  const [formData, setFormData] = useState<ResumeData>({
    full_name: "",
    email: "",
    phone: "",
    address: "",
    linkedin_url: "",
    personal_website: "",
    education: [],
    work_experience: [],
    activities: [],
    awards: [],
    skills: [],
    certifications: [],
    projects: [],
    languages: [],
  });
  
  const [uploadedFile, setUploadedFile] = useState<File | null>(null);
  const [uploadedFilePath, setUploadedFilePath] = useState<string | null>(null);
  const [isUploading, setIsUploading] = useState(false);

  // Fetch resume request by token
  // All public-form access goes through token-checked RPCs; the token is
  // verified server-side on every call.
  const { data: request, isLoading: isLoadingRequest, error: requestError, refetch: refetchRequest } = useQuery({
    queryKey: ["public-resume-request", token],
    queryFn: async () => {
      if (!token) throw new Error(tr("无效链接", "Invalid link"));

      const { data, error } = await supabase.rpc("get_resume_request_by_token", { p_token: token });
      const row = Array.isArray(data) ? data[0] : null;
      if (error || !row) throw new Error(tr("链接无效或已过期", "This link is invalid or has expired"));
      return row;
    },
    enabled: !!token,
    retry: false,
  });

  // Fetch existing resume data
  const { data: existingData } = useQuery({
    queryKey: ["public-resume-data", request?.id],
    queryFn: async () => {
      if (!request || !token) return null;

      const { data, error } = await supabase.rpc("get_resume_data_by_token", { p_token: token });
      if (error) throw error;
      return Array.isArray(data) ? data[0] ?? null : null;
    },
    enabled: !!request,
  });

  // Load existing data into form
  useEffect(() => {
    if (existingData) {
      setFormData({
        ...formData,
        full_name: existingData.full_name || "",
        email: existingData.email || "",
        phone: existingData.phone || "",
        address: existingData.address || "",
        linkedin_url: existingData.linkedin_url || "",
        personal_website: existingData.personal_website || "",
        education: (existingData.education as unknown as Education[]) || [],
        work_experience: (existingData.work_experience as unknown as WorkExperience[]) || [],
        activities: (existingData.activities as unknown as Activity[]) || [],
        awards: (existingData.awards as unknown as Award[]) || [],
        skills: (existingData.skills as unknown as string[]) || [],
        certifications: (existingData.certifications as unknown as string[]) || [],
        projects: (existingData.projects as unknown as ResumeData['projects']) || [],
        languages: (existingData.languages as unknown as ResumeData['languages']) || [],
      });
    }
  }, [existingData]);

  // File upload handler
  const handleFileUpload = async (file: File) => {
    if (!request) return;
    
    setIsUploading(true);
    try {
      const fileExt = file.name.split('.').pop();
      const fileName = `${request.id}/${Date.now()}.${fileExt}`;
      
      const { data, error } = await supabase.storage
        .from('resume-uploads')
        .upload(fileName, file);
      
      if (error) throw error;
      
      setUploadedFile(file);
      setUploadedFilePath(data.path);
      toast.success(tr("文件上传成功", "File uploaded"));
    } catch (error: any) {
      console.error("Upload error:", error);
      toast.error(tr("文件上传失败: ", "Upload failed: ") + error.message);
    } finally {
      setIsUploading(false);
    }
  };

  // Save mutation
  const saveMutation = useMutation({
    mutationFn: async (submit: boolean) => {
      if (!request || !token) throw new Error(tr("无效请求", "Invalid request"));

      const dataToSave: { [key: string]: Json } = {
        full_name: formData.full_name,
        email: formData.email,
        phone: formData.phone,
        address: formData.address,
        linkedin_url: formData.linkedin_url,
        personal_website: formData.personal_website,
        education: JSON.parse(JSON.stringify(formData.education)),
        work_experience: JSON.parse(JSON.stringify(formData.work_experience)),
        activities: JSON.parse(JSON.stringify(formData.activities)),
        awards: JSON.parse(JSON.stringify(formData.awards)),
        skills: JSON.parse(JSON.stringify(formData.skills)),
        certifications: JSON.parse(JSON.stringify(formData.certifications)),
        projects: JSON.parse(JSON.stringify(formData.projects)),
        languages: JSON.parse(JSON.stringify(formData.languages)),
      };
      
      // Include uploaded file path if exists
      if (uploadedFilePath) {
        dataToSave.uploaded_file_path = uploadedFilePath;
      }
      
      const { error } = await supabase.rpc("save_resume_data_by_token", {
        p_token: token,
        p_data: dataToSave,
        p_submit: submit,
      });
      if (error) throw error;
    },
    onSuccess: (_, submit) => {
      toast.success(submit ? tr("简历信息已提交，感谢你的填写！", "Resume info submitted. Thank you!") : tr("保存成功", "Saved"));
      if (submit) refetchRequest();
    },
    onError: (error) => {
      toast.error(tr("保存失败: ", "Couldn't save: ") + error.message);
    },
  });

  // Array field helpers
  const addEducation = () => {
    setFormData({
      ...formData,
      education: [...formData.education, { school: "", degree: "", field: "", startDate: "", endDate: "", gpa: "", description: "" }],
    });
  };

  const addWorkExperience = () => {
    setFormData({
      ...formData,
      work_experience: [...formData.work_experience, { company: "", position: "", startDate: "", endDate: "", description: "", achievements: [] }],
    });
  };

  const addActivity = () => {
    setFormData({
      ...formData,
      activities: [...formData.activities, { name: "", role: "", startDate: "", endDate: "", description: "" }],
    });
  };

  const addAward = () => {
    setFormData({
      ...formData,
      awards: [...formData.awards, { name: "", issuer: "", date: "", description: "" }],
    });
  };

  const removeItem = (field: keyof ResumeData, index: number) => {
    const arr = formData[field] as any[];
    setFormData({
      ...formData,
      [field]: arr.filter((_, i) => i !== index),
    });
  };

  const updateArrayField = <T,>(field: keyof ResumeData, index: number, updates: Partial<T>) => {
    const arr = [...(formData[field] as T[])];
    arr[index] = { ...arr[index], ...updates };
    setFormData({ ...formData, [field]: arr });
  };

  // Loading state
  if (isLoadingRequest) {
    return (
      <div className="min-h-screen flex items-center justify-center bg-background">
        <div className="text-center">
          <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-primary mx-auto"></div>
          <p className="mt-4 text-muted-foreground">{tr("加载中...", "Loading...")}</p>
        </div>
      </div>
    );
  }

  // Error state
  if (requestError || !token) {
    return (
      <div className="min-h-screen flex items-center justify-center bg-background p-4">
        <Card className="max-w-md w-full">
          <CardContent className="pt-6">
            <div className="text-center">
              <AlertCircle className="mx-auto h-16 w-16 text-destructive mb-4" />
              <h2 className="text-xl font-semibold mb-2">{tr("链接无效", "Invalid link")}</h2>
              <p className="text-muted-foreground">
                {tr("此链接可能已过期或无效。请联系你的顾问获取新的表单链接。", "This link may have expired or be invalid. Please ask your counselor for a new form link.")}
              </p>
            </div>
          </CardContent>
        </Card>
      </div>
    );
  }

  // Already submitted state
  if (request?.status === 'submitted' || request?.status === 'generated' || request?.status === 'completed') {
    return (
      <div className="min-h-screen flex items-center justify-center bg-background p-4">
        <Card className="max-w-md w-full">
          <CardContent className="pt-6">
            <div className="text-center">
              <CheckCircle className="mx-auto h-16 w-16 text-primary mb-4" />
              <h2 className="text-xl font-semibold mb-2">{tr("信息已提交", "Submitted")}</h2>
              <p className="text-muted-foreground">
                {tr("你的简历信息已提交，谢谢配合！", "Your resume info has been submitted. Thank you!")}
              </p>
            </div>
          </CardContent>
        </Card>
      </div>
    );
  }

  return (
    <div className="min-h-screen bg-background py-8 px-4">
      <div className="max-w-4xl mx-auto space-y-6">
        <Card>
          <CardHeader>
            <div className="flex items-center gap-3">
              <FileText className="h-8 w-8 text-primary" />
              <div>
                <CardTitle>{tr("简历信息收集表", "Resume information form")}</CardTitle>
                <CardDescription>
                  {tr("请完整填写以下信息，用于生成专业简历", "Please fill in the information below to create a professional resume")}
                </CardDescription>
              </div>
            </div>
            {request?.due_date && (
              <div className="flex items-center gap-2 text-sm text-muted-foreground mt-4">
                <Calendar className="h-4 w-4" />
                {tr("截止日期: ", "Due: ")}{format(new Date(request.due_date), tr("yyyy年MM月dd日", "MMM d, yyyy"))}
              </div>
            )}
            {request?.message && (
              <p className="text-sm text-muted-foreground mt-2 p-3 bg-muted rounded-lg">
                {tr("备注: ", "Note: ")}{request.message}
              </p>
            )}
          </CardHeader>
        </Card>

        {/* File Upload Section */}
        <Card>
          <CardHeader>
            <CardTitle className="text-lg flex items-center gap-2">
              <Upload className="h-5 w-5" />
              {tr("上传现有简历（可选）", "Upload an existing resume (optional)")}
            </CardTitle>
            <CardDescription>
              {tr("如果你已经有现成的简历文件，可以直接上传。支持 PDF、Word 等格式。", "If you already have a resume file, you can upload it. PDF, Word and similar formats are supported.")}
            </CardDescription>
          </CardHeader>
          <CardContent>
            <input
              type="file"
              ref={fileInputRef}
              className="hidden"
              accept=".pdf,.doc,.docx,.txt"
              onChange={(e) => {
                const file = e.target.files?.[0];
                if (file) {
                  if (file.size > 10 * 1024 * 1024) {
                    toast.error(tr("文件大小不能超过 10MB", "File must be under 10 MB"));
                    return;
                  }
                  handleFileUpload(file);
                }
              }}
            />
            
            {uploadedFile ? (
              <div className="flex items-center gap-3 p-4 bg-muted rounded-lg">
                <File className="h-8 w-8 text-primary" />
                <div className="flex-1">
                  <p className="font-medium">{uploadedFile.name}</p>
                  <p className="text-sm text-muted-foreground">
                    {(uploadedFile.size / 1024).toFixed(1)} KB
                  </p>
                </div>
                <Button
                  variant="outline"
                  size="sm"
                  onClick={() => {
                    setUploadedFile(null);
                    setUploadedFilePath(null);
                  }}
                >
                  <Trash2 className="h-4 w-4" />
                </Button>
              </div>
            ) : (
              <Button
                variant="outline"
                className="w-full h-24 border-dashed"
                onClick={() => fileInputRef.current?.click()}
                disabled={isUploading}
              >
                {isUploading ? (
                  <div className="flex items-center gap-2">
                    <div className="animate-spin rounded-full h-4 w-4 border-b-2 border-primary"></div>
                    {tr("上传中...", "Uploading...")}
                  </div>
                ) : (
                  <div className="flex flex-col items-center gap-2">
                    <Upload className="h-6 w-6" />
                    <span>{tr("点击上传简历文件", "Click to upload a resume file")}</span>
                    <span className="text-xs text-muted-foreground">{tr("支持 PDF、Word 格式，最大 10MB", "PDF or Word, up to 10 MB")}</span>
                  </div>
                )}
              </Button>
            )}
          </CardContent>
        </Card>

        <Tabs defaultValue="personal" className="w-full">
          <TabsList className="w-full flex-wrap h-auto gap-1">
            <TabsTrigger value="personal">{tr("个人信息", "Personal")}</TabsTrigger>
            <TabsTrigger value="education">{tr("教育背景", "Education")}</TabsTrigger>
            <TabsTrigger value="experience">{tr("工作经历", "Work experience")}</TabsTrigger>
            <TabsTrigger value="activities">{tr("课外活动", "Activities")}</TabsTrigger>
            <TabsTrigger value="awards">{tr("奖项荣誉", "Awards")}</TabsTrigger>
            <TabsTrigger value="skills">{tr("技能语言", "Skills & languages")}</TabsTrigger>
          </TabsList>

          <TabsContent value="personal">
            <Card>
              <CardContent className="pt-6 space-y-4">
                <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                  <div className="space-y-2">
                    <Label>{tr("姓名 *", "Name *")}</Label>
                    <Input
                      value={formData.full_name}
                      onChange={(e) => setFormData({ ...formData, full_name: e.target.value })}
                      placeholder={tr("请输入姓名", "Your name")}
                    />
                  </div>
                  <div className="space-y-2">
                    <Label>{tr("邮箱 *", "Email *")}</Label>
                    <Input
                      type="email"
                      value={formData.email}
                      onChange={(e) => setFormData({ ...formData, email: e.target.value })}
                      placeholder={tr("请输入邮箱", "Your email")}
                    />
                  </div>
                  <div className="space-y-2">
                    <Label>{tr("电话", "Phone")}</Label>
                    <Input
                      value={formData.phone}
                      onChange={(e) => setFormData({ ...formData, phone: e.target.value })}
                      placeholder={tr("请输入电话号码", "Your phone number")}
                    />
                  </div>
                  <div className="space-y-2">
                    <Label>{tr("地址", "Address")}</Label>
                    <Input
                      value={formData.address}
                      onChange={(e) => setFormData({ ...formData, address: e.target.value })}
                      placeholder={tr("请输入地址", "Your address")}
                    />
                  </div>
                  <div className="space-y-2">
                    <Label>LinkedIn</Label>
                    <Input
                      value={formData.linkedin_url}
                      onChange={(e) => setFormData({ ...formData, linkedin_url: e.target.value })}
                      placeholder={tr("LinkedIn个人主页URL", "LinkedIn profile URL")}
                    />
                  </div>
                  <div className="space-y-2">
                    <Label>{tr("个人网站", "Website")}</Label>
                    <Input
                      value={formData.personal_website}
                      onChange={(e) => setFormData({ ...formData, personal_website: e.target.value })}
                      placeholder={tr("个人网站URL", "Website URL")}
                    />
                  </div>
                </div>
              </CardContent>
            </Card>
          </TabsContent>

          <TabsContent value="education">
            <Card>
              <CardContent className="pt-6 space-y-4">
                {formData.education.map((edu, index) => (
                  <div key={index} className="border rounded-lg p-4 space-y-4">
                    <div className="flex justify-between items-center">
                      <h4 className="font-medium">{tr("教育经历", "Education")} {index + 1}</h4>
                      <Button variant="ghost" size="sm" onClick={() => removeItem("education", index)}>
                        <Trash2 className="h-4 w-4" />
                      </Button>
                    </div>
                    <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                      <div className="space-y-2">
                        <Label>{tr("学校名称 *", "School *")}</Label>
                        <Input
                          value={edu.school}
                          onChange={(e) => updateArrayField<Education>("education", index, { school: e.target.value })}
                          placeholder={tr("学校名称", "School")}
                        />
                      </div>
                      <div className="space-y-2">
                        <Label>{tr("学位/学历", "Degree / level")}</Label>
                        <Input
                          value={edu.degree}
                          onChange={(e) => updateArrayField<Education>("education", index, { degree: e.target.value })}
                          placeholder={tr("如: 高中、本科", "e.g. High school, Bachelor's")}
                        />
                      </div>
                      <div className="space-y-2">
                        <Label>{tr("专业方向", "Field of study")}</Label>
                        <Input
                          value={edu.field}
                          onChange={(e) => updateArrayField<Education>("education", index, { field: e.target.value })}
                          placeholder={tr("专业方向", "Field of study")}
                        />
                      </div>
                      <div className="space-y-2">
                        <Label>GPA</Label>
                        <Input
                          value={edu.gpa || ""}
                          onChange={(e) => updateArrayField<Education>("education", index, { gpa: e.target.value })}
                          placeholder={tr("如: 3.8/4.0", "e.g. 3.8/4.0")}
                        />
                      </div>
                      <div className="space-y-2">
                        <Label>{tr("开始时间", "Start")}</Label>
                        <Input
                          type="month"
                          value={edu.startDate}
                          onChange={(e) => updateArrayField<Education>("education", index, { startDate: e.target.value })}
                        />
                      </div>
                      <div className="space-y-2">
                        <Label>{tr("结束时间", "End")}</Label>
                        <Input
                          type="month"
                          value={edu.endDate}
                          onChange={(e) => updateArrayField<Education>("education", index, { endDate: e.target.value })}
                        />
                      </div>
                    </div>
                    <div className="space-y-2">
                      <Label>{tr("描述", "Description")}</Label>
                      <Textarea
                        value={edu.description || ""}
                        onChange={(e) => updateArrayField<Education>("education", index, { description: e.target.value })}
                        placeholder={tr("相关课程、成就等", "Relevant courses, achievements, etc.")}
                      />
                    </div>
                  </div>
                ))}
                <Button variant="outline" onClick={addEducation} className="w-full">
                  <Plus className="mr-2 h-4 w-4" />
                  {tr("添加教育经历", "Add education")}
                </Button>
              </CardContent>
            </Card>
          </TabsContent>

          <TabsContent value="experience">
            <Card>
              <CardContent className="pt-6 space-y-4">
                {formData.work_experience.map((exp, index) => (
                  <div key={index} className="border rounded-lg p-4 space-y-4">
                    <div className="flex justify-between items-center">
                      <h4 className="font-medium">{tr("工作/实习经历", "Work / internships")} {index + 1}</h4>
                      <Button variant="ghost" size="sm" onClick={() => removeItem("work_experience", index)}>
                        <Trash2 className="h-4 w-4" />
                      </Button>
                    </div>
                    <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                      <div className="space-y-2">
                        <Label>{tr("公司/组织名称 *", "Company / organization *")}</Label>
                        <Input
                          value={exp.company}
                          onChange={(e) => updateArrayField<WorkExperience>("work_experience", index, { company: e.target.value })}
                          placeholder={tr("公司名称", "Company")}
                        />
                      </div>
                      <div className="space-y-2">
                        <Label>{tr("职位 *", "Position *")}</Label>
                        <Input
                          value={exp.position}
                          onChange={(e) => updateArrayField<WorkExperience>("work_experience", index, { position: e.target.value })}
                          placeholder={tr("职位名称", "Position")}
                        />
                      </div>
                      <div className="space-y-2">
                        <Label>{tr("开始时间", "Start")}</Label>
                        <Input
                          type="month"
                          value={exp.startDate}
                          onChange={(e) => updateArrayField<WorkExperience>("work_experience", index, { startDate: e.target.value })}
                        />
                      </div>
                      <div className="space-y-2">
                        <Label>{tr("结束时间", "End")}</Label>
                        <Input
                          type="month"
                          value={exp.endDate}
                          onChange={(e) => updateArrayField<WorkExperience>("work_experience", index, { endDate: e.target.value })}
                        />
                      </div>
                    </div>
                    <div className="space-y-2">
                      <Label>{tr("工作描述", "Description")}</Label>
                      <Textarea
                        value={exp.description}
                        onChange={(e) => updateArrayField<WorkExperience>("work_experience", index, { description: e.target.value })}
                        placeholder={tr("描述你的工作职责和成果", "Describe your responsibilities and results")}
                      />
                    </div>
                  </div>
                ))}
                <Button variant="outline" onClick={addWorkExperience} className="w-full">
                  <Plus className="mr-2 h-4 w-4" />
                  {tr("添加工作经历", "Add work experience")}
                </Button>
              </CardContent>
            </Card>
          </TabsContent>

          <TabsContent value="activities">
            <Card>
              <CardContent className="pt-6 space-y-4">
                {formData.activities.map((activity, index) => (
                  <div key={index} className="border rounded-lg p-4 space-y-4">
                    <div className="flex justify-between items-center">
                      <h4 className="font-medium">{tr("课外活动", "Activities")} {index + 1}</h4>
                      <Button variant="ghost" size="sm" onClick={() => removeItem("activities", index)}>
                        <Trash2 className="h-4 w-4" />
                      </Button>
                    </div>
                    <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                      <div className="space-y-2">
                        <Label>{tr("活动名称 *", "Activity *")}</Label>
                        <Input
                          value={activity.name}
                          onChange={(e) => updateArrayField<Activity>("activities", index, { name: e.target.value })}
                          placeholder={tr("活动或组织名称", "Activity or organization")}
                        />
                      </div>
                      <div className="space-y-2">
                        <Label>{tr("角色/职位", "Role / position")}</Label>
                        <Input
                          value={activity.role}
                          onChange={(e) => updateArrayField<Activity>("activities", index, { role: e.target.value })}
                          placeholder={tr("你的角色", "Your role")}
                        />
                      </div>
                      <div className="space-y-2">
                        <Label>{tr("开始时间", "Start")}</Label>
                        <Input
                          type="month"
                          value={activity.startDate}
                          onChange={(e) => updateArrayField<Activity>("activities", index, { startDate: e.target.value })}
                        />
                      </div>
                      <div className="space-y-2">
                        <Label>{tr("结束时间", "End")}</Label>
                        <Input
                          type="month"
                          value={activity.endDate}
                          onChange={(e) => updateArrayField<Activity>("activities", index, { endDate: e.target.value })}
                        />
                      </div>
                    </div>
                    <div className="space-y-2">
                      <Label>{tr("活动描述", "Description")}</Label>
                      <Textarea
                        value={activity.description}
                        onChange={(e) => updateArrayField<Activity>("activities", index, { description: e.target.value })}
                        placeholder={tr("描述你的贡献和成果", "Describe your contribution and results")}
                      />
                    </div>
                  </div>
                ))}
                <Button variant="outline" onClick={addActivity} className="w-full">
                  <Plus className="mr-2 h-4 w-4" />
                  {tr("添加课外活动", "Add activity")}
                </Button>
              </CardContent>
            </Card>
          </TabsContent>

          <TabsContent value="awards">
            <Card>
              <CardContent className="pt-6 space-y-4">
                {formData.awards.map((award, index) => (
                  <div key={index} className="border rounded-lg p-4 space-y-4">
                    <div className="flex justify-between items-center">
                      <h4 className="font-medium">{tr("奖项", "Awards")} {index + 1}</h4>
                      <Button variant="ghost" size="sm" onClick={() => removeItem("awards", index)}>
                        <Trash2 className="h-4 w-4" />
                      </Button>
                    </div>
                    <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                      <div className="space-y-2">
                        <Label>{tr("奖项名称 *", "Award *")}</Label>
                        <Input
                          value={award.name}
                          onChange={(e) => updateArrayField<Award>("awards", index, { name: e.target.value })}
                          placeholder={tr("奖项名称", "Award")}
                        />
                      </div>
                      <div className="space-y-2">
                        <Label>{tr("颁发机构", "Issued by")}</Label>
                        <Input
                          value={award.issuer}
                          onChange={(e) => updateArrayField<Award>("awards", index, { issuer: e.target.value })}
                          placeholder={tr("颁发机构", "Issued by")}
                        />
                      </div>
                      <div className="space-y-2">
                        <Label>{tr("获奖日期", "Date received")}</Label>
                        <Input
                          type="month"
                          value={award.date}
                          onChange={(e) => updateArrayField<Award>("awards", index, { date: e.target.value })}
                        />
                      </div>
                    </div>
                    <div className="space-y-2">
                      <Label>{tr("描述", "Description")}</Label>
                      <Textarea
                        value={award.description || ""}
                        onChange={(e) => updateArrayField<Award>("awards", index, { description: e.target.value })}
                        placeholder={tr("奖项描述", "Description")}
                      />
                    </div>
                  </div>
                ))}
                <Button variant="outline" onClick={addAward} className="w-full">
                  <Plus className="mr-2 h-4 w-4" />
                  {tr("添加奖项", "Add award")}
                </Button>
              </CardContent>
            </Card>
          </TabsContent>

          <TabsContent value="skills">
            <Card>
              <CardContent className="pt-6 space-y-6">
                <div className="space-y-4">
                  <Label className="text-base font-medium">{tr("技能（用逗号分隔）", "Skills (comma-separated)")}</Label>
                  <Textarea
                    value={formData.skills.join(", ")}
                    onChange={(e) => setFormData({ ...formData, skills: e.target.value.split(",").map(s => s.trim()).filter(Boolean) })}
                    placeholder={tr("如: Python, 数据分析, 公共演讲, 项目管理", "e.g. Python, data analysis, public speaking, project management")}
                    rows={3}
                  />
                </div>

                <div className="space-y-4">
                  <Label className="text-base font-medium">{tr("语言能力", "Languages")}</Label>
                  {formData.languages.map((lang, index) => (
                    <div key={index} className="flex gap-4 items-center">
                      <Input
                        value={lang.language}
                        onChange={(e) => {
                          const newLangs = [...formData.languages];
                          newLangs[index] = { ...lang, language: e.target.value };
                          setFormData({ ...formData, languages: newLangs });
                        }}
                        placeholder={tr("语言", "Language")}
                        className="flex-1"
                      />
                      <Input
                        value={lang.proficiency}
                        onChange={(e) => {
                          const newLangs = [...formData.languages];
                          newLangs[index] = { ...lang, proficiency: e.target.value };
                          setFormData({ ...formData, languages: newLangs });
                        }}
                        placeholder={tr("熟练程度", "Proficiency")}
                        className="flex-1"
                      />
                      <Button
                        variant="ghost"
                        size="sm"
                        onClick={() => {
                          setFormData({
                            ...formData,
                            languages: formData.languages.filter((_, i) => i !== index),
                          });
                        }}
                      >
                        <Trash2 className="h-4 w-4" />
                      </Button>
                    </div>
                  ))}
                  <Button
                    variant="outline"
                    onClick={() => {
                      setFormData({
                        ...formData,
                        languages: [...formData.languages, { language: "", proficiency: "" }],
                      });
                    }}
                    className="w-full"
                  >
                    <Plus className="mr-2 h-4 w-4" />
                    {tr("添加语言", "Add language")}
                  </Button>
                </div>

                <div className="space-y-4">
                  <Label className="text-base font-medium">{tr("证书（用逗号分隔）", "Certifications (comma-separated)")}</Label>
                  <Textarea
                    value={formData.certifications.join(", ")}
                    onChange={(e) => setFormData({ ...formData, certifications: e.target.value.split(",").map(s => s.trim()).filter(Boolean) })}
                    placeholder={tr("如: AWS认证, PMP, CFA Level 1", "e.g. AWS Certified, PMP, CFA Level 1")}
                    rows={2}
                  />
                </div>
              </CardContent>
            </Card>
          </TabsContent>
        </Tabs>

        <Card>
          <CardContent className="pt-6">
            <div className="flex flex-col sm:flex-row gap-4">
              <Button
                variant="outline"
                className="flex-1"
                onClick={() => saveMutation.mutate(false)}
                disabled={saveMutation.isPending}
              >
                <Save className="mr-2 h-4 w-4" />
                {tr("保存草稿", "Save draft")}
              </Button>
              <Button
                className="flex-1"
                onClick={() => saveMutation.mutate(true)}
                disabled={saveMutation.isPending || !formData.full_name || !formData.email}
              >
                {saveMutation.isPending ? tr("提交中...", "Submitting...") : tr("提交信息", "Submit")}
              </Button>
            </div>
          </CardContent>
        </Card>
      </div>
    </div>
  );
}
