.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_6682d0:near
public CTaskComplexGoToPointAndStandStillTimed__m24
public loc_66dca7
public loc_66dcc8
.text segment byte public use32 'CODE'
CTaskComplexGoToPointAndStandStillTimed__m24:
mov eax, dword ptr [ecx + 028h]
test eax, eax
jl short loc_66dca7
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + 02Ch], edx
mov dword ptr [ecx + 030h], eax
mov byte ptr [ecx + 034h], 1
loc_66dca7:
and byte ptr [ecx + 024h], 0FBh
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax + 046Ch]
test dh, 1
push eax
je short loc_66dcc8
push 02C0h
call near ptr sub_6682d0
ret 4
loc_66dcc8:
push 0384h
call near ptr sub_6682d0
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
