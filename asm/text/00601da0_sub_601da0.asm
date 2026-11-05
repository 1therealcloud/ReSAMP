.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CEventGroup5FlushEb:near
extern _ZN14CEntityScanner5ClearEv:near
extern dummy_4BC550:near
extern sub_5fff90:near
extern sub_681850:near
public sub_601da0
.text segment byte public use32 'CODE'
sub_601da0:
push esi
mov esi, ecx
push edi
lea ecx, [esi + 4]
call near ptr sub_681850
xor edi, edi
lea ecx, [esi + 038h]
mov dword ptr [esi + 054h], edi
mov dword ptr [esi + 058h], edi
mov dword ptr [esi + 05Ch], edi
mov dword ptr [esi + 060h], edi
mov dword ptr [esi + 064h], edi
call near ptr dummy_4BC550
push edi
lea ecx, [esi + 068h]
call near ptr _ZN11CEventGroup5FlushEb
lea ecx, [esi + 0D4h]
call near ptr _ZN14CEntityScanner5ClearEv
lea ecx, [esi + 0124h]
call near ptr _ZN14CEntityScanner5ClearEv
pop edi
lea ecx, [esi + 01A8h]
pop esi
jmp near ptr sub_5fff90
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
