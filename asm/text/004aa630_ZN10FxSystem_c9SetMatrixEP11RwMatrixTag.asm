.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN10FxSystem_c9SetMatrixEP11RwMatrixTag
public loc_4aa64d
.text segment byte public use32 'CODE'
_ZN10FxSystem_c9SetMatrixEP11RwMatrixTag:
mov eax, ecx
test byte ptr [eax + 062h], 1
je short loc_4aa64d
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [eax + 0Ch]
mov ecx, 010h
rep movsd
pop edi
pop esi
ret 4
loc_4aa64d:
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax + 0Ch], ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
