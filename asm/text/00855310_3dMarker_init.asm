.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10C3dMarkers14m_aMarkerArrayE:byte
extern __vector_constructor:near
extern _atexit:near
extern dummy_720F60:near
extern dummy_720F70:near
extern sub_856bd0:near
public _3dMarker_init
.text segment byte public use32 'CODE'
_3dMarker_init:
push offset dummy_720F70
push offset dummy_720F60
push 020h
push 0A0h
push offset _ZN10C3dMarkers14m_aMarkerArrayE
call near ptr __vector_constructor
push offset sub_856bd0
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
