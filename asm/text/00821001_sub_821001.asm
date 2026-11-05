.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__LocalFree@4:byte
extern sub_820ce6:near
public sub_821001
public loc_821017
.text segment byte public use32 'CODE'
sub_821001:
push esi
mov esi, ecx
call near ptr sub_820ce6
test byte ptr [esp + 8], 1
je short loc_821017
push esi
call dword ptr ds:[__imp__LocalFree@4]
loc_821017:
mov eax, esi
pop esi
ret 4
.text ends
end
