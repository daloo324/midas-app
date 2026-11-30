import { SECTORS } from "@/lib/validation/clients";

export function SectorSelect({
  defaultValue,
}: {
  defaultValue?: string | null;
}) {
  return (
    <select className="field" name="industry" defaultValue={defaultValue ?? ""}>
      <option value="">Choose a sector</option>
      {SECTORS.map((s) => (
        <option key={s} value={s}>
          {s}
        </option>
      ))}
    </select>
  );
}
