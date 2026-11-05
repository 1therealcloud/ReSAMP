.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10C3dMarkers16ms_user3dMarkersE:byte
extern unk_c802e4:byte
public _ZN10C3dMarkers21User3dMarkerDeleteAllEv
public loc_7210b5
.text segment byte public use32 'CODE'
_ZN10C3dMarkers21User3dMarkerDeleteAllEv:
mov eax, offset _ZN10C3dMarkers16ms_user3dMarkersE
loc_7210b5:
mov byte ptr [eax], 0
add eax, 01Ch
cmp eax, offset unk_c802e4
jl short loc_7210b5
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
