.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10C3dMarkers16ms_user3dMarkersE:byte
extern _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi:near
extern unk_c802e4:byte
public _ZN10C3dMarkers17LoadUser3dMarkersEv
public loc_5d42e6
.text segment byte public use32 'CODE'
_ZN10C3dMarkers17LoadUser3dMarkersEv:
push esi
mov esi, offset _ZN10C3dMarkers16ms_user3dMarkersE
loc_5d42e6:
push 01Ch
push esi
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esi, 01Ch
add esp, 8
cmp esi, offset unk_c802e4
jl short loc_5d42e6
mov al, 1
pop esi
ret
.text ends
end
