.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPool_CEvent_New:near
extern _ZN6CPools13ms_pEventPoolE:byte
public _ZN6CEventnwEj
.text segment byte public use32 'CODE'
_ZN6CEventnwEj:
mov ecx, dword ptr ds:[_ZN6CPools13ms_pEventPoolE]
jmp near ptr CPool_CEvent_New
db 090h,090h,090h,090h,090h
.text ends
end
