.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN9CRenderer16RenderOneNonRoadEP7CEntity:near
extern a1:byte
public _ZN9CRenderer24RenderFirstPersonVehicleEv
public loc_553d3d
public loc_553dba
.text segment byte public use32 'CODE'
_ZN9CRenderer24RenderFirstPersonVehicleEv:
mov eax, dword ptr ds:[a1]
test eax, eax
je near ptr loc_553dba
mov eax, dword ptr ds:[_ZN6CWorld7PlayersE]
movsx ecx, byte ptr [eax + 0718h]
imul ecx, ecx, 01Ch
mov edx, dword ptr [ecx + eax*1 + 05A0h]
push ebx
xor bl, bl
cmp edx, 01Ch
jne short loc_553d3d
mov edx, dword ptr ds:[_RwEngineInstance]
push 050h
push 01Eh
mov bl, 1
call dword ptr [edx + 020h]
add esp, 8
loc_553d3d:
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 0Eh
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[a1]
push eax
call near ptr _ZN9CRenderer16RenderOneNonRoadEP7CEntity
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Eh
call dword ptr [ecx + 020h]
add esp, 03Ch
cmp bl, 1
pop ebx
jne short loc_553dba
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 01Eh
call dword ptr [edx + 020h]
add esp, 8
loc_553dba:
ret
db 090h,090h,090h,090h,090h
.text ends
end
