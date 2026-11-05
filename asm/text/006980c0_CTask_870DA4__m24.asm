.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_6973b0:near
public CTask_870DA4__m24
.text segment byte public use32 'CODE'
CTask_870DA4__m24:
mov edx, dword ptr [esp + 4]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push edx
push 0CAh
mov dword ptr [ecx + 018h], eax
mov dword ptr [ecx + 01Ch], 04E20h
mov byte ptr [ecx + 020h], 1
call near ptr sub_6973b0
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
