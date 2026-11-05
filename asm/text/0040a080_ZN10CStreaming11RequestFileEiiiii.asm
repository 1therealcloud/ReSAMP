.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN10CStreaming12RequestModelEii:near
extern unk_8e4904:byte
extern unk_8e4cc7:byte
extern unk_8e4cc8:byte
extern unk_8e4ccc:byte
public _ZN10CStreaming11RequestFileEiiiii
public loc_40a0de
.text segment byte public use32 'CODE'
_ZN10CStreaming11RequestFileEiiiii:
push ebx
mov ebx, dword ptr [esp + 014h]
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
lea esi, [ebp + ebp*4]
push edi
mov edi, dword ptr [esp + 018h]
mov eax, ebx
shl esi, 2
mov ecx, dword ptr [esi + unk_8e4ccc]
shl eax, 018h
or edi, eax
test ecx, ecx
je short loc_40a0de
movzx eax, byte ptr [esi + unk_8e4cc7]
lea edx, [eax + eax*2]
shl edx, 4
mov eax, dword ptr [edx + unk_8e4904]
add eax, dword ptr [esi + unk_8e4cc8]
cmp eax, edi
jne short loc_40a0de
cmp ecx, dword ptr [esp + 01Ch]
jne short loc_40a0de
mov eax, dword ptr [esp + 024h]
push eax
push ebp
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
ret
loc_40a0de:
push ebp
call near ptr _ZN10CStreaming11RemoveModelEi
mov edx, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 020h]
push edx
and edi, 0FFFFFFh
mov dword ptr [esi + unk_8e4cc8], edi
mov dword ptr [esi + unk_8e4ccc], ecx
push ebp
mov byte ptr [esi + unk_8e4cc7], bl
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
