.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10C3dMarkers16ms_user3dMarkersE:byte
public _ZN10C3dMarkers18User3dMarkerDeleteEi
public loc_7210a7
.text segment byte public use32 'CODE'
_ZN10C3dMarkers18User3dMarkerDeleteEi:
mov eax, dword ptr [esp + 4]
test eax, eax
jl short loc_7210a7
cmp eax, 4
jg short loc_7210a7
imul eax, eax, 01Ch
mov byte ptr [eax + _ZN10C3dMarkers16ms_user3dMarkersE], 0
loc_7210a7:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
