.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e4904:byte
public _ZN14CStreamingInfo16GetCdPosnAndSizeERjS0_
public loc_4075ac
.text segment byte public use32 'CODE'
_ZN14CStreamingInfo16GetCdPosnAndSizeERjS0_:
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
jne short loc_4075ac
xor al, al
ret 8
loc_4075ac:
movzx eax, byte ptr [ecx + 7]
lea eax, [eax + eax*2]
shl eax, 4
mov edx, dword ptr [eax + unk_8e4904]
add edx, dword ptr [ecx + 8]
mov eax, dword ptr [esp + 4]
mov dword ptr [eax], edx
mov ecx, dword ptr [ecx + 0Ch]
mov edx, dword ptr [esp + 8]
mov dword ptr [edx], ecx
mov al, 1
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
