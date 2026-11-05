.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?allocate@?$CPool@VCBuilding@@@@QAEPAX@Z:near
extern _ZN6CPools16ms_pBuildingPoolE:byte
public _ZN9CBuildingnwEj
.text segment byte public use32 'CODE'
_ZN9CBuildingnwEj:
mov ecx, dword ptr ds:[_ZN6CPools16ms_pBuildingPoolE]
jmp near ptr ?allocate@?$CPool@VCBuilding@@@@QAEPAX@Z
db 090h,090h,090h,090h,090h
.text ends
end
