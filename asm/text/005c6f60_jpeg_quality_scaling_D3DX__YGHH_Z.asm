.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?jpeg_quality_scaling@D3DX@@YGHH@Z
public loc_5c6f76
public loc_5c6f80
public loc_5c6f8a
.text segment byte public use32 'CODE'
?jpeg_quality_scaling@D3DX@@YGHH@Z:
mov ecx, dword ptr [esp + 4]
test ecx, ecx
jg short loc_5c6f76
mov eax, 01388h
cdq
mov ecx, 1
idiv ecx
ret
loc_5c6f76:
cmp ecx, 064h
jle short loc_5c6f8a
mov ecx, 064h
loc_5c6f80:
mov eax, 064h
sub eax, ecx
shl eax, 1
ret
loc_5c6f8a:
cmp ecx, 032h
jge short loc_5c6f80
mov eax, 01388h
cdq
idiv ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
