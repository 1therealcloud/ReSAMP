.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CPtrListDoubleLink5FlushEv:near
extern _ZN6CCover11m_NumPointsE:byte
extern _ZN6CCover26m_ListOfProcessedBuildingsE:byte
extern _ZN6CCover9m_aPointsE:byte
public _ZN6CCover4InitEv
public loc_698730
.text segment byte public use32 'CODE'
_ZN6CCover4InitEv:
mov ecx, offset _ZN6CCover26m_ListOfProcessedBuildingsE
mov dword ptr ds:[_ZN6CCover11m_NumPointsE], 0
call near ptr _ZN18CPtrListDoubleLink5FlushEv
mov eax, offset _ZN6CCover9m_aPointsE
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_698730:
mov byte ptr [eax], 0
add eax, 01Ch
cmp eax, offset _ZN6CCover26m_ListOfProcessedBuildingsE
jl short loc_698730
ret
db 090h,090h
.text ends
end
