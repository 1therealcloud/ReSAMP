.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CVehicle6RenderEv:near
public _ZN6CPlane6RenderEv
.text segment byte public use32 'CODE'
_ZN6CPlane6RenderEv:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 0BB8h
mov dword ptr [ecx + 04D0h], eax
jmp near ptr _ZN8CVehicle6RenderEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
