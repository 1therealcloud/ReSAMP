.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aTheInfoStructAllocat:byte
extern aThePngStructAllocate:byte
extern sub_7d05d0:near
extern sub_7d34f0:near
public sub_7d0560
public loc_7d058a
public loc_7d05b1
.text segment byte public use32 'CODE'
sub_7d0560:
push esi
mov esi, dword ptr [esp + 010h]
cmp esi, 01F4h
jae short loc_7d058a
mov eax, dword ptr [esp + 8]
push offset aThePngStructAllocate
mov dword ptr [eax + 040h], 0
mov ecx, dword ptr [esp + 0Ch]
push ecx
call near ptr sub_7d34f0
add esp, 8
loc_7d058a:
cmp dword ptr [esp + 014h], 0120h
jae short loc_7d05b1
mov edx, dword ptr [esp + 8]
push offset aTheInfoStructAllocat
mov dword ptr [edx + 040h], 0
mov eax, dword ptr [esp + 0Ch]
push eax
call near ptr sub_7d34f0
add esp, 8
loc_7d05b1:
mov ecx, dword ptr [esp + 0Ch]
push esi
lea edx, [esp + 0Ch]
push ecx
push edx
call near ptr sub_7d05d0
add esp, 0Ch
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
