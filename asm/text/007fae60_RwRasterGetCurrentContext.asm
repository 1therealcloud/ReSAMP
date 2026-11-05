.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c980d8:byte
public _RwRasterGetCurrentContext
.text segment byte public use32 'CODE'
_RwRasterGetCurrentContext:
mov eax, dword ptr ds:[unk_c980d8]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [eax + ecx*1 + 028h]
lea eax, [eax + edx*4]
mov eax, dword ptr [eax + ecx*1]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
