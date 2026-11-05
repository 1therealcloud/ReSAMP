.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CRenderer15ms_lodDistScaleE:byte
public GetDrawDistance
.text segment byte public use32 'CODE'
GetDrawDistance:
fld dword ptr ds:[_ZN9CRenderer15ms_lodDistScaleE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
