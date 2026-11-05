.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CVehicleStruct__allocate:near
extern _ZN17CVehicleModelInfo17CVehicleStructure11m_pInfoPoolE:byte
public _sub_4C9570
.text segment byte public use32 'CODE'
_sub_4C9570:
mov ecx, dword ptr ds:[_ZN17CVehicleModelInfo17CVehicleStructure11m_pInfoPoolE]
jmp near ptr _CPool_CVehicleStruct__allocate
db 090h,090h,090h,090h,090h
.text ends
end
