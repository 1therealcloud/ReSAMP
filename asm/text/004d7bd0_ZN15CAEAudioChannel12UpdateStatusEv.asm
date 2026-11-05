.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CAEAudioChannel__Lost:near
public _ZN15CAEAudioChannel12UpdateStatusEv
public loc_4d7bef
.text segment byte public use32 'CODE'
_ZN15CAEAudioChannel12UpdateStatusEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax]
push edi
lea edi, [esi + 05Ch]
push edi
push eax
call dword ptr [ecx + 024h]
test byte ptr [edi], 2
pop edi
je short loc_4d7bef
mov ecx, esi
pop esi
jmp near ptr CAEAudioChannel__Lost
loc_4d7bef:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
