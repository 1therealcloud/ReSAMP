.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CPtrListDoubleLink5FlushEv:near
extern _ZN6CCover26m_ListOfProcessedBuildingsE:byte
public _sub_53BB40
.text segment byte public use32 'CODE'
_sub_53BB40:
mov ecx, offset _ZN6CCover26m_ListOfProcessedBuildingsE
jmp near ptr _ZN18CPtrListDoubleLink5FlushEv
db 090h,090h,090h,090h,090h,090h
.text ends
end
