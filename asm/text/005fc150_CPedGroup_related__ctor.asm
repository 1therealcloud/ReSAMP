.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5f7250:near
extern unk_86c6bc:byte
public CPedGroup_related__ctor
.text segment byte public use32 'CODE'
CPedGroup_related__ctor:
push esi
mov esi, ecx
push edi
xor eax, eax
lea edi, [esi + 0Ch]
mov ecx, 8
rep stosd
mov eax, dword ptr ds:[unk_86c6bc]
lea edi, [esi + 030h]
mov ecx, edi
mov dword ptr [esi + 02Ch], eax
call near ptr sub_5f7250
mov dword ptr [edi], esi
pop edi
mov byte ptr [esi + 02D0h], 0
mov dword ptr [esi + 8], esi
mov dword ptr [esi], 0
mov byte ptr [esi + 4], 1
mov eax, esi
pop esi
ret
db 090h,090h,090h
.text ends
end
