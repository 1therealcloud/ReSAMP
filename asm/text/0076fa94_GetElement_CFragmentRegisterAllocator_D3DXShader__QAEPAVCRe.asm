.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?RegisterHash@D3DXShader@@YGIPBD@Z:near
extern __imp__lstrcmpiA@8:byte
public ?GetElement@CFragmentRegisterAllocator@D3DXShader@@QAEPAVCRegisterEntryNode@2@PBD@Z
public loc_76faa5
public loc_76fab8
public loc_76fabe
public loc_76fac2
.text segment byte public use32 'CODE'
?GetElement@CFragmentRegisterAllocator@D3DXShader@@QAEPAVCRegisterEntryNode@2@PBD@Z:
push esi
push dword ptr [esp + 8]
mov esi, ecx
call near ptr ?RegisterHash@D3DXShader@@YGIPBD@Z
mov esi, dword ptr [esi + eax*4]
jmp short loc_76fab8
loc_76faa5:
push dword ptr [esp + 8]
push dword ptr [esi]
call dword ptr ds:[__imp__lstrcmpiA@8]
test eax, eax
je short loc_76fac2
mov esi, dword ptr [esi + 020h]
loc_76fab8:
test esi, esi
jne short loc_76faa5
xor eax, eax
loc_76fabe:
pop esi
ret 4
loc_76fac2:
mov eax, esi
jmp short loc_76fabe
.text ends
end
