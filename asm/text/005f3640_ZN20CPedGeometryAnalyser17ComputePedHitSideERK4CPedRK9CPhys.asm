.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CPedGeometryAnalyser17ComputePedHitSideERK4CPedRK7CVector:near
public _ZN20CPedGeometryAnalyser17ComputePedHitSideERK4CPedRK9CPhysical
.text segment byte public use32 'CODE'
_ZN20CPedGeometryAnalyser17ComputePedHitSideERK4CPedRK9CPhysical:
mov eax, dword ptr [esp + 8]
add eax, 044h
mov dword ptr [esp + 8], eax
jmp near ptr _ZN20CPedGeometryAnalyser17ComputePedHitSideERK4CPedRK7CVector
.text ends
end
