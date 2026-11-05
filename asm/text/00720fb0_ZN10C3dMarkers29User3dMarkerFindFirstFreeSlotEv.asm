.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10C3dMarkers16ms_user3dMarkersE:byte
extern unk_c802e4:byte
public _ZN10C3dMarkers29User3dMarkerFindFirstFreeSlotEv
public loc_720fb7
public loc_720fcb
.text segment byte public use32 'CODE'
_ZN10C3dMarkers29User3dMarkerFindFirstFreeSlotEv:
xor eax, eax
mov ecx, offset _ZN10C3dMarkers16ms_user3dMarkersE
loc_720fb7:
cmp byte ptr [ecx], 0
je short loc_720fcb
add ecx, 01Ch
inc eax
cmp ecx, offset unk_c802e4
jl short loc_720fb7
or eax, 0FFFFFFFFh
loc_720fcb:
ret
db 090h,090h,090h,090h
.text ends
end
