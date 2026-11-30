
import StudentEvaluationManager from "./StudentEvaluationManager";
import { tr } from "@/i18n/lang";
import { useLanguage } from "@/i18n/LanguageProvider";

export default function CollegeEvaluationManagement() {
  useLanguage();
  return (
    <div className="w-full max-w-full px-4">
      <h2 className="text-2xl font-bold mb-6">{tr("大学录取评估管理", "College admission evaluations")}</h2>
      <StudentEvaluationManager />
    </div>
  );
}
