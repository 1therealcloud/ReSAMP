.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znaj:near
extern aNull:byte
extern strcasecmp:near
public _ZN17CVehicleModelInfo11SetAnimFileEPKc
public loc_4c7699
public loc_4c76a0
public loc_4c76c0
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo11SetAnimFileEPKc:
push esi
mov esi, dword ptr [esp + 8]
push edi
push offset aNull
push esi
mov edi, ecx
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_4c7699
mov dword ptr [edi + 0304h], 0FFFFFFFFh
pop edi
pop esi
ret 4
loc_4c7699:
mov eax, esi
lea edx, [eax + 1]
mov edi, edi
loc_4c76a0:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_4c76a0
sub eax, edx
inc eax
push eax
call near ptr _Znaj
add esp, 4
mov dword ptr [edi + 0304h], eax
mov ecx, esi
mov edx, eax
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4c76c0:
mov al, byte ptr [ecx]
inc ecx
mov byte ptr [edx], al
inc edx
test al, al
jne short loc_4c76c0
pop edi
pop esi
ret 4
db 090h
.text ends
end
