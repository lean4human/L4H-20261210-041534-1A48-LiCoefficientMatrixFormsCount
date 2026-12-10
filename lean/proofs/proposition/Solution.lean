-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Quantum.Entanglement.QubitSupportCoefficientForms

open D5.S3.Quantum.Entanglement

private theorem liCoefficientMatrixForms_eq_forms (p : ℕ) :
    LiCoefficientMatrixForms.forms p = QubitSupportCoefficientForms.forms p := by
  ext f
  constructor
  · rintro ⟨n, c, rfl⟩
    let upstream : QubitSupportCoefficientForms.Config n p :=
      { P := c.P
        nonempty := c.nonempty
        x := c.x
        y := c.y
        x_supported := c.x_supported
        y_bits := c.y_bits
        first_zero := c.first_zero
        sigma := c.sigma
        increasing := c.increasing
        sigma_supported := c.sigma_supported
        varying := c.varying }
    exact ⟨n, upstream, rfl⟩
  · rintro ⟨n, c, rfl⟩
    let localConfig : LiCoefficientMatrixForms.Config n p :=
      { P := c.P
        nonempty := c.nonempty
        x := c.x
        y := c.y
        x_supported := c.x_supported
        y_bits := c.y_bits
        first_zero := c.first_zero
        sigma := c.sigma
        increasing := c.increasing
        sigma_supported := c.sigma_supported
        varying := c.varying }
    exact ⟨n, localConfig, rfl⟩

theorem wishpool_solution : wishpool_target_prop := by
  intro p hp
  rw [liCoefficientMatrixForms_eq_forms p]
  exact (QubitSupportCoefficientForms.result p (Nat.succ_le_of_lt hp.pos)).1
