.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN16CAEStaticChannel14IsSoundPlayingEv
public loc_4f0f4a
public loc_4f0f5f
.text segment byte public use32 'CODE'
_ZN16CAEStaticChannel14IsSoundPlayingEv:
mov eax, dword ptr [ecx + 8]
test eax, eax
jne short loc_4f0f4a
xor al, al
ret
loc_4f0f4a:
mov al, byte ptr [ecx + 038h]
test al, al
jne short loc_4f0f5f
mov al, byte ptr [ecx + 062h]
test al, al
jne short loc_4f0f5f
mov eax, dword ptr [ecx + 05Ch]
and eax, 1
ret
loc_4f0f5f:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
