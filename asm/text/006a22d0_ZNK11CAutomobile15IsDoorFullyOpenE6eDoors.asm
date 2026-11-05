.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK5CDoor11IsFullyOpenEv:near
public _ZNK11CAutomobile15IsDoorFullyOpenE6eDoors
public loc_6a22ff
.text segment byte public use32 'CODE'
_ZNK11CAutomobile15IsDoorFullyOpenE6eDoors:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, ecx
lea eax, [edi + edi*2 + 0B7h]
lea ecx, [esi + eax*8]
call near ptr _ZNK5CDoor11IsFullyOpenEv
test al, al
jne short loc_6a22ff
mov edx, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [edx + 098h]
test al, al
jne short loc_6a22ff
pop edi
pop esi
ret 4
loc_6a22ff:
pop edi
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
