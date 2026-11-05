.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public sub_63c900
public loc_63c931
.text segment byte public use32 'CODE'
sub_63c900:
sub esp, 8
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub eax, dword ptr [ecx + 020h]
cdq
push esi
mov esi, dword ptr [ecx + 028h]
idiv esi
mov dword ptr [esp + 8], esi
and eax, 080000001h
mov dword ptr [esp + 4], edx
fild dword ptr [esp + 4]
fidiv dword ptr [esp + 8]
fstp dword ptr [ecx + 02Ch]
jns short loc_63c931
dec eax
or eax, 0FFFFFFFEh
inc eax
loc_63c931:
mov dword ptr [ecx + 030h], eax
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
