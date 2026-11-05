.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6A0540
.text segment byte public use32 'CODE'
_sub_6A0540:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + 4], edx
movzx dx, byte ptr [esp + 0Ch]
mov dword ptr [ecx], eax
mov al, byte ptr [esp + 010h]
mov byte ptr [ecx + 0Ah], al
add edx, dword ptr [esp + 014h]
mov word ptr [ecx + 8], dx
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
