.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CGarages10NoRespraysE:byte
extern _ZN8CGarages10NumGaragesE:byte
extern _ZN8CGarages12BombsAreFreeE:byte
extern _ZN8CGarages12CrushedCarIdE:byte
extern _ZN8CGarages13CarsCollectedE:byte
extern _ZN8CGarages14MessageEndTimeE:byte
extern _ZN8CGarages14PlayerInGarageE:byte
extern _ZN8CGarages16MessageStartTimeE:byte
extern _ZN8CGarages17BankVansCollectedE:byte
extern _ZN8CGarages17CarTypesCollectedE:byte
extern _ZN8CGarages19LastTimeHelpMessageE:byte
extern _ZN8CGarages19PoliceCarsCollectedE:byte
extern _ZN8CGarages21LastGaragePlayerWasInE:byte
extern unk_96abea:byte
extern unk_96acea:byte
extern unk_96bff0:byte
extern unk_96bff4:byte
extern unk_96bff8:byte
public _ZN8CGarages4InitEv
public loc_447190
public loc_447197
.text segment byte public use32 'CODE'
_ZN8CGarages4InitEv:
push ebx
xor ebx, ebx
or eax, 0FFFFFFFFh
mov dword ptr ds:[_ZN8CGarages10NumGaragesE], ebx
mov dword ptr ds:[_ZN8CGarages14MessageEndTimeE], ebx
mov dword ptr ds:[_ZN8CGarages16MessageStartTimeE], ebx
mov byte ptr ds:[_ZN8CGarages14PlayerInGarageE], bl
mov byte ptr ds:[_ZN8CGarages12BombsAreFreeE], bl
mov dword ptr ds:[_ZN8CGarages13CarsCollectedE], ebx
mov dword ptr ds:[_ZN8CGarages17BankVansCollectedE], ebx
mov dword ptr ds:[_ZN8CGarages19PoliceCarsCollectedE], ebx
mov dword ptr ds:[_ZN8CGarages17CarTypesCollectedE], ebx
mov dword ptr ds:[unk_96bff0], ebx
mov dword ptr ds:[unk_96bff4], ebx
mov dword ptr ds:[unk_96bff8], ebx
mov dword ptr ds:[_ZN8CGarages12CrushedCarIdE], eax
mov dword ptr ds:[_ZN8CGarages19LastTimeHelpMessageE], ebx
mov dword ptr ds:[_ZN8CGarages21LastGaragePlayerWasInE], eax
mov byte ptr ds:[_ZN8CGarages10NoRespraysE], bl
mov edx, offset unk_96abea
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_447190:
mov eax, edx
mov ecx, 014h
loc_447197:
mov word ptr [eax], bx
add eax, 0100h
dec ecx
jne short loc_447197
add edx, 040h
cmp edx, offset unk_96acea
jl short loc_447190
pop ebx
ret
db 090h
.text ends
end
