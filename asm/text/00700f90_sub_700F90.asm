.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c401ec:byte
extern unk_c401f0:byte
extern unk_c40208:byte
extern unk_c4020c:byte
extern unk_c40224:byte
extern unk_c40228:byte
extern unk_c40240:byte
extern unk_c40244:byte
public _sub_700F90
.text segment byte public use32 'CODE'
_sub_700F90:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr ds:[unk_c401ec], eax
mov eax, dword ptr [esp + 010h]
mov dword ptr ds:[unk_c401f0], ecx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr ds:[unk_c40208], edx
mov edx, dword ptr [esp + 020h]
mov dword ptr ds:[unk_c4020c], eax
mov eax, dword ptr [esp + 014h]
mov dword ptr ds:[unk_c40224], ecx
mov ecx, dword ptr [esp + 018h]
mov dword ptr ds:[unk_c40228], edx
mov dword ptr ds:[unk_c40240], eax
mov dword ptr ds:[unk_c40244], ecx
ret
db 090h,090h
.text ends
end
