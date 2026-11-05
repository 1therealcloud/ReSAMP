.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c924e0:byte
extern unk_c924e4:byte
public _Z15_rpGeometryOpenPvii
.text segment byte public use32 'CODE'
_Z15_rpGeometryOpenPvii:
mov eax, dword ptr [esp + 8]
mov dword ptr ds:[unk_c924e0], eax
mov eax, dword ptr ds:[unk_c924e4]
inc eax
mov dword ptr ds:[unk_c924e4], eax
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
