.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_640f30:near
public CTask_86E7FC__m24
public loc_644226
.text segment byte public use32 'CODE'
CTask_86E7FC__m24:
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
push 0
jne short loc_644226
push 0CAh
call near ptr sub_640f30
ret 4
loc_644226:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push 02BDh
mov dword ptr [ecx + 010h], eax
mov dword ptr [ecx + 014h], 02710h
mov byte ptr [ecx + 018h], 1
call near ptr sub_640f30
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
