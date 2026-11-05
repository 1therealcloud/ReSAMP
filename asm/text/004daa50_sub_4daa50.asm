.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern unk_8ad908:byte
extern unk_8ad90c:byte
public sub_4daa50
public loc_4daa73
.text segment byte public use32 'CODE'
sub_4daa50:
push ebx
push esi
push edi
movzx edi, byte ptr [esp + 010h]
mov esi, edi
shl esi, 4
mov eax, dword ptr [esi + unk_8ad908]
mov ebx, ecx
cmp eax, dword ptr [esi + unk_8ad90c]
jne short loc_4daa73
pop edi
pop esi
pop ebx
ret 4
loc_4daa73:
mov ecx, dword ptr [esi + unk_8ad90c]
mov edx, dword ptr [esi + unk_8ad908]
push ecx
push edx
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add esp, 8
cmp ax, word ptr [ebx + edi*2 + 07Ch]
je short loc_4daa73
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
