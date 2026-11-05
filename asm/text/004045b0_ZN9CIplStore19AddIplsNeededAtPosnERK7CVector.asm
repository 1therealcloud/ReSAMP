.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e3fa8:byte
extern unk_8e3fd0:byte
extern unk_8e3fd4:byte
extern unk_8e3fd8:byte
public _ZN9CIplStore19AddIplsNeededAtPosnERK7CVector
.text segment byte public use32 'CODE'
_ZN9CIplStore19AddIplsNeededAtPosnERK7CVector:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax]
mov dword ptr ds:[unk_8e3fd0], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr ds:[unk_8e3fd4], edx
mov eax, dword ptr [eax + 8]
mov byte ptr ds:[unk_8e3fa8], 1
mov dword ptr ds:[unk_8e3fd8], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
