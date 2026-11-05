.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10C3dMarkers14m_aMarkerArrayE:byte
extern __vector_destructor:near
extern dummy_720F70:near
public sub_856bd0
.text segment byte public use32 'CODE'
sub_856bd0:
push offset dummy_720F70
push 020h
push 0A0h
push offset _ZN10C3dMarkers14m_aMarkerArrayE
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
