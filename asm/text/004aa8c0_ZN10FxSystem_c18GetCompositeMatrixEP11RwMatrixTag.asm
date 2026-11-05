.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_:near
public _ZN10FxSystem_c18GetCompositeMatrixEP11RwMatrixTag
public loc_4aa8dc
.text segment byte public use32 'CODE'
_ZN10FxSystem_c18GetCompositeMatrixEP11RwMatrixTag:
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
jne short loc_4aa8dc
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
lea esi, [ecx + 010h]
mov ecx, 010h
rep movsd
pop edi
pop esi
ret 4
loc_4aa8dc:
push eax
mov eax, dword ptr [esp + 8]
add ecx, 010h
push ecx
push eax
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
