.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern MenuNumber:byte
extern _ZN11CMenuSystem13InputGridMenuEh:near
extern _ZN11CMenuSystem15DisplayGridMenuEhh:near
extern _ZN11CMenuSystem16CurrentMenuInUseE:byte
extern _ZN11CMenuSystem17InputStandardMenuEh:near
extern _ZN11CMenuSystem19DisplayStandardMenuEhh:near
extern _ZN11CMenuSystem5InputEh:near
extern _ZN11CMenuSystem9MenuInUseE:byte
public _ZN11CMenuSystem7ProcessEa
public loc_582653
public loc_582680
public loc_58268c
public loc_582695
public loc_5826d6
public loc_5826de
public loc_5826e7
public loc_58271c
public loc_582727
public loc_582754
public loc_58275c
public loc_58275f
public loc_582779
.text segment byte public use32 'CODE'
_ZN11CMenuSystem7ProcessEa:
push ebx
mov ebx, dword ptr [esp + 8]
cmp bl, 09Dh
push esi
jne near ptr loc_582727
mov cl, byte ptr ds:[_ZN11CMenuSystem16CurrentMenuInUseE]
xor bl, bl
push edi
mov byte ptr [esp + 010h], bl
xor esi, esi
mov edi, offset _ZN11CMenuSystem9MenuInUseE
loc_582653:
movsx eax, cl
cmp esi, eax
je short loc_582695
mov al, byte ptr [esi + MenuNumber]
test al, al
je short loc_582695
mov edx, dword ptr [edi]
movzx eax, byte ptr [edx + 040h]
sub eax, 0
je short loc_582680
dec eax
jne short loc_582695
mov eax, dword ptr [esp + 010h]
push 0
push eax
call near ptr _ZN11CMenuSystem15DisplayGridMenuEhh
jmp short loc_58268c
loc_582680:
mov ecx, dword ptr [esp + 010h]
push 0
push ecx
call near ptr _ZN11CMenuSystem19DisplayStandardMenuEhh
loc_58268c:
mov cl, byte ptr ds:[_ZN11CMenuSystem16CurrentMenuInUseE]
add esp, 8
loc_582695:
inc bl
inc esi
add edi, 4
cmp bl, 2
mov byte ptr [esp + 010h], bl
jb short loc_582653
movsx edx, cl
mov al, byte ptr [edx + MenuNumber]
test al, al
pop edi
je near ptr loc_582779
movzx eax, cl
mov edx, dword ptr [eax*4 + _ZN11CMenuSystem9MenuInUseE]
movzx eax, byte ptr [edx + 040h]
sub eax, 0
je short loc_5826d6
dec eax
jne short loc_5826e7
push 1
push ecx
call near ptr _ZN11CMenuSystem15DisplayGridMenuEhh
jmp short loc_5826de
loc_5826d6:
push 1
push ecx
call near ptr _ZN11CMenuSystem19DisplayStandardMenuEhh
loc_5826de:
mov cl, byte ptr ds:[_ZN11CMenuSystem16CurrentMenuInUseE]
add esp, 8
loc_5826e7:
movsx eax, cl
mov edx, dword ptr [eax*4 + _ZN11CMenuSystem9MenuInUseE]
mov al, byte ptr [edx + 03F8h]
test al, al
je short loc_582779
movzx eax, cl
mov edx, dword ptr [eax*4 + _ZN11CMenuSystem9MenuInUseE]
movzx eax, byte ptr [edx + 040h]
sub eax, 0
je short loc_58271c
dec eax
jne short loc_582779
pop esi
pop ebx
mov dword ptr [esp + 4], ecx
jmp near ptr _ZN11CMenuSystem13InputGridMenuEh
loc_58271c:
pop esi
pop ebx
mov dword ptr [esp + 4], ecx
jmp near ptr _ZN11CMenuSystem17InputStandardMenuEh
loc_582727:
movsx esi, bl
mov al, byte ptr [esi + MenuNumber]
test al, al
je short loc_582779
movzx eax, bl
mov ecx, dword ptr [eax*4 + _ZN11CMenuSystem9MenuInUseE]
movzx eax, byte ptr [ecx + 040h]
sub eax, 0
je short loc_582754
dec eax
jne short loc_58275f
push 1
push ebx
call near ptr _ZN11CMenuSystem15DisplayGridMenuEhh
jmp short loc_58275c
loc_582754:
push 1
push ebx
call near ptr _ZN11CMenuSystem19DisplayStandardMenuEhh
loc_58275c:
add esp, 8
loc_58275f:
mov edx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov al, byte ptr [edx + 03F8h]
test al, al
je short loc_582779
push ebx
call near ptr _ZN11CMenuSystem5InputEh
add esp, 4
loc_582779:
pop esi
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
