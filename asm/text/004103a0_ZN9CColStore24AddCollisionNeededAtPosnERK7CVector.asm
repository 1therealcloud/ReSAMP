.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_965558:byte
extern unk_965580:byte
extern unk_965584:byte
extern unk_965588:byte
public _ZN9CColStore24AddCollisionNeededAtPosnERK7CVector
.text segment byte public use32 'CODE'
_ZN9CColStore24AddCollisionNeededAtPosnERK7CVector:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax]
mov dword ptr ds:[unk_965580], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr ds:[unk_965584], edx
mov eax, dword ptr [eax + 8]
mov byte ptr ds:[unk_965558], 1
mov dword ptr ds:[unk_965588], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
