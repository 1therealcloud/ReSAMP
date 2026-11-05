.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioChannelC2Etjt:near
extern _ZTV16CAEStaticChannel:byte
public _ZN16CAEStaticChannelC2Etjt
.text segment byte public use32 'CODE'
_ZN16CAEStaticChannelC2Etjt:
mov eax, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 8]
push esi
push eax
mov eax, dword ptr [esp + 0Ch]
mov esi, ecx
mov ecx, dword ptr [esp + 018h]
push ecx
push edx
push eax
mov ecx, esi
call near ptr _ZN15CAEAudioChannelC2Etjt
mov cl, byte ptr [esp + 010h]
xor al, al
mov byte ptr [esi + 060h], al
mov byte ptr [esi + 062h], al
mov dword ptr [esi], offset _ZTV16CAEStaticChannel
mov byte ptr [esi + 08Ah], cl
mov eax, esi
pop esi
ret 014h
db 090h,090h,090h,090h
.text ends
end
