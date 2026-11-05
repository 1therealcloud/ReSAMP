.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z17_rpGeometryAddRefP10RpGeometry
.text segment byte public use32 'CODE'
_Z17_rpGeometryAddRefP10RpGeometry:
mov eax, dword ptr [esp + 4]
inc word ptr [eax + 0Eh]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
