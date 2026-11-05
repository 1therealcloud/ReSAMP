.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b1c:byte
public _CSurfaceData__getTyreGrip
.text segment byte public use32 'CODE'
_CSurfaceData__getTyreGrip:
mov eax, dword ptr [esp + 4]
lea eax, [eax + eax*2 + 024h]
movsx ecx, byte ptr [ecx + eax*4]
mov dword ptr [esp + 4], ecx
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858b1c]
ret 4
db 090h,090h,090h
.text ends
end
