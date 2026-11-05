.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CControllerState5ClearEv:near
extern unk_b736c0:byte
extern unk_b736c2:byte
extern unk_b736c4:byte
extern unk_b736c6:byte
extern unk_b736c8:byte
extern unk_b736ca:byte
extern unk_b736cc:byte
extern unk_b736ce:byte
extern unk_b736d0:byte
extern unk_b736d2:byte
extern unk_b736d4:byte
extern unk_b736d6:byte
extern unk_b736d8:byte
extern unk_b736da:byte
extern unk_b736dc:byte
extern unk_b736de:byte
extern unk_b736e0:byte
extern unk_b736e2:byte
extern unk_b736e4:byte
extern unk_b736e6:byte
extern unk_b736e8:byte
extern unk_b736ea:byte
extern unk_b736ec:byte
extern unk_b736ee:byte
public _ZN4CPad28ReconcileTwoControllersInputERK16CControllerStateS2_
public loc_53f553
public loc_53f560
public loc_53f565
public loc_53f571
public loc_53f577
public loc_53f583
public loc_53f589
public loc_53f595
public loc_53f59b
public loc_53f5a7
public loc_53f5ad
public loc_53f5b9
public loc_53f5bf
public loc_53f5cb
public loc_53f5d1
public loc_53f5dd
public loc_53f5e3
public loc_53f5ef
public loc_53f5f5
public loc_53f601
public loc_53f607
public loc_53f613
public loc_53f619
public loc_53f625
public loc_53f62b
public loc_53f637
public loc_53f63d
public loc_53f649
public loc_53f64f
public loc_53f65b
public loc_53f661
public loc_53f66d
public loc_53f673
public loc_53f694
public loc_53f6a0
public loc_53f6a7
public loc_53f6c2
public loc_53f6c9
public loc_53f6ed
public loc_53f6f9
public loc_53f700
public loc_53f71d
public loc_53f724
public loc_53f734
public loc_53f73b
public loc_53f745
public loc_53f757
public loc_53f75f
public loc_53f769
public loc_53f78d
public loc_53f7b1
public loc_53f7d5
public loc_53f7f9
public loc_53f80b
public loc_53f813
public loc_53f81a
public loc_53f82c
public loc_53f834
public loc_53f83b
public loc_53f847
public loc_53f854
public loc_53f859
public loc_53f865
public loc_53f86b
public loc_53f877
public loc_53f87d
public loc_53f889
public loc_53f88f
public loc_53f89d
public loc_53f8ab
public loc_53f8c0
public loc_53f8cf
public loc_53f8dd
public loc_53f8f2
.text segment byte public use32 'CODE'
_ZN4CPad28ReconcileTwoControllersInputERK16CControllerStateS2_:
push ebp
push esi
push edi
mov ecx, offset unk_b736c0
call near ptr _ZN16CControllerState5ClearEv
mov esi, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 018h]
xor edi, edi
cmp word ptr [esi + 8], di
jne short loc_53f553
cmp word ptr [edx + 8], di
je short loc_53f560
loc_53f553:
mov eax, 0FFh
mov word ptr ds:[unk_b736c8], ax
jmp short loc_53f565
loc_53f560:
mov eax, 0FFh
loc_53f565:
cmp word ptr [esi + 0Ah], di
jne short loc_53f571
cmp word ptr [edx + 0Ah], di
je short loc_53f577
loc_53f571:
mov word ptr ds:[unk_b736ca], ax
loc_53f577:
cmp word ptr [esi + 0Ch], di
jne short loc_53f583
cmp word ptr [edx + 0Ch], di
je short loc_53f589
loc_53f583:
mov word ptr ds:[unk_b736cc], ax
loc_53f589:
cmp word ptr [esi + 0Eh], di
jne short loc_53f595
cmp word ptr [edx + 0Eh], di
je short loc_53f59b
loc_53f595:
mov word ptr ds:[unk_b736ce], ax
loc_53f59b:
cmp word ptr [esi + 018h], di
jne short loc_53f5a7
cmp word ptr [edx + 018h], di
je short loc_53f5ad
loc_53f5a7:
mov word ptr ds:[unk_b736d8], ax
loc_53f5ad:
cmp word ptr [esi + 01Ah], di
jne short loc_53f5b9
cmp word ptr [edx + 01Ah], di
je short loc_53f5bf
loc_53f5b9:
mov word ptr ds:[unk_b736da], ax
loc_53f5bf:
cmp word ptr [esi + 01Ch], di
jne short loc_53f5cb
cmp word ptr [edx + 01Ch], di
je short loc_53f5d1
loc_53f5cb:
mov word ptr ds:[unk_b736dc], ax
loc_53f5d1:
cmp word ptr [esi + 01Eh], di
jne short loc_53f5dd
cmp word ptr [edx + 01Eh], di
je short loc_53f5e3
loc_53f5dd:
mov word ptr ds:[unk_b736de], ax
loc_53f5e3:
cmp word ptr [esi + 020h], di
jne short loc_53f5ef
cmp word ptr [edx + 020h], di
je short loc_53f5f5
loc_53f5ef:
mov word ptr ds:[unk_b736e0], ax
loc_53f5f5:
cmp word ptr [esi + 022h], di
jne short loc_53f601
cmp word ptr [edx + 022h], di
je short loc_53f607
loc_53f601:
mov word ptr ds:[unk_b736e2], ax
loc_53f607:
cmp word ptr [esi + 024h], di
jne short loc_53f613
cmp word ptr [edx + 024h], di
je short loc_53f619
loc_53f613:
mov word ptr ds:[unk_b736e4], ax
loc_53f619:
cmp word ptr [esi + 026h], di
jne short loc_53f625
cmp word ptr [edx + 026h], di
je short loc_53f62b
loc_53f625:
mov word ptr ds:[unk_b736e6], ax
loc_53f62b:
cmp word ptr [esi + 028h], di
jne short loc_53f637
cmp word ptr [edx + 028h], di
je short loc_53f63d
loc_53f637:
mov word ptr ds:[unk_b736e8], ax
loc_53f63d:
cmp word ptr [esi + 02Ah], di
jne short loc_53f649
cmp word ptr [edx + 02Ah], di
je short loc_53f64f
loc_53f649:
mov word ptr ds:[unk_b736ea], ax
loc_53f64f:
cmp word ptr [esi + 02Eh], di
jne short loc_53f65b
cmp word ptr [edx + 02Eh], di
je short loc_53f661
loc_53f65b:
mov word ptr ds:[unk_b736ee], ax
loc_53f661:
cmp word ptr [esi + 02Ch], di
jne short loc_53f66d
cmp word ptr [edx + 02Ch], di
je short loc_53f673
loc_53f66d:
mov word ptr ds:[unk_b736ec], ax
loc_53f673:
mov cx, word ptr [esi]
cmp cx, di
jl short loc_53f6a0
mov ax, word ptr [edx]
cmp ax, di
jl short loc_53f6a0
cmp cx, ax
jle short loc_53f694
mov bp, cx
mov word ptr ds:[unk_b736c0], bp
jmp short loc_53f6a7
loc_53f694:
mov bp, ax
mov word ptr ds:[unk_b736c0], bp
jmp short loc_53f6a7
loc_53f6a0:
mov bp, word ptr ds:[unk_b736c0]
loc_53f6a7:
mov cx, word ptr [esi]
cmp cx, di
jg short loc_53f6c9
mov ax, word ptr [edx]
cmp ax, di
jg short loc_53f6c9
cmp cx, ax
mov bp, cx
jl short loc_53f6c2
mov bp, ax
loc_53f6c2:
mov word ptr ds:[unk_b736c0], bp
loc_53f6c9:
mov cx, word ptr [esi + 2]
cmp cx, di
push ebx
jl short loc_53f6f9
mov ax, word ptr [edx + 2]
cmp ax, di
jl short loc_53f6f9
cmp cx, ax
jle short loc_53f6ed
mov bx, cx
mov word ptr ds:[unk_b736c2], bx
jmp short loc_53f700
loc_53f6ed:
mov bx, ax
mov word ptr ds:[unk_b736c2], bx
jmp short loc_53f700
loc_53f6f9:
mov bx, word ptr ds:[unk_b736c2]
loc_53f700:
mov cx, word ptr [esi + 2]
cmp cx, di
jg short loc_53f724
mov ax, word ptr [edx + 2]
cmp ax, di
jg short loc_53f724
cmp cx, ax
mov bx, cx
jl short loc_53f71d
mov bx, ax
loc_53f71d:
mov word ptr ds:[unk_b736c2], bx
loc_53f724:
mov ax, word ptr [esi]
cmp ax, di
jle short loc_53f734
cmp word ptr [edx], di
jl short loc_53f73b
cmp ax, di
loc_53f734:
jge short loc_53f745
cmp word ptr [edx], di
jle short loc_53f745
loc_53f73b:
xor bp, bp
mov word ptr ds:[unk_b736c0], bp
loc_53f745:
mov ax, word ptr [esi + 2]
cmp ax, di
jle short loc_53f757
cmp word ptr [edx + 2], di
jl short loc_53f75f
cmp ax, di
loc_53f757:
jge short loc_53f769
cmp word ptr [edx + 2], di
jle short loc_53f769
loc_53f75f:
xor bx, bx
mov word ptr ds:[unk_b736c2], bx
loc_53f769:
mov cx, word ptr [esi + 4]
cmp cx, di
jl short loc_53f78d
mov ax, word ptr [edx + 4]
cmp ax, di
jl short loc_53f78d
cmp cx, ax
mov word ptr ds:[unk_b736c4], cx
jg short loc_53f78d
mov word ptr ds:[unk_b736c4], ax
loc_53f78d:
mov cx, word ptr [esi + 4]
cmp cx, di
jg short loc_53f7b1
mov ax, word ptr [edx + 4]
cmp ax, di
jg short loc_53f7b1
cmp cx, ax
mov word ptr ds:[unk_b736c4], cx
jl short loc_53f7b1
mov word ptr ds:[unk_b736c4], ax
loc_53f7b1:
mov cx, word ptr [esi + 6]
cmp cx, di
jl short loc_53f7d5
mov ax, word ptr [edx + 6]
cmp ax, di
jl short loc_53f7d5
cmp cx, ax
mov word ptr ds:[unk_b736c6], cx
jg short loc_53f7d5
mov word ptr ds:[unk_b736c6], ax
loc_53f7d5:
mov cx, word ptr [esi + 6]
cmp cx, di
jg short loc_53f7f9
mov ax, word ptr [edx + 6]
cmp ax, di
jg short loc_53f7f9
cmp cx, ax
mov word ptr ds:[unk_b736c6], cx
jl short loc_53f7f9
mov word ptr ds:[unk_b736c6], ax
loc_53f7f9:
mov ax, word ptr [esi + 4]
cmp ax, di
jle short loc_53f80b
cmp word ptr [edx + 4], di
jl short loc_53f813
cmp ax, di
loc_53f80b:
jge short loc_53f81a
cmp word ptr [edx + 4], di
jle short loc_53f81a
loc_53f813:
mov word ptr ds:[unk_b736c4], di
loc_53f81a:
mov ax, word ptr [esi + 6]
cmp ax, di
jle short loc_53f82c
cmp word ptr [edx + 6], di
jl short loc_53f834
cmp ax, di
loc_53f82c:
jge short loc_53f83b
cmp word ptr [edx + 6], di
jle short loc_53f83b
loc_53f834:
mov word ptr ds:[unk_b736c6], di
loc_53f83b:
cmp word ptr [esi + 010h], di
jne short loc_53f847
cmp word ptr [edx + 010h], di
je short loc_53f854
loc_53f847:
mov eax, 0FFh
mov word ptr ds:[unk_b736d0], ax
jmp short loc_53f859
loc_53f854:
mov eax, 0FFh
loc_53f859:
cmp word ptr [esi + 012h], di
jne short loc_53f865
cmp word ptr [edx + 012h], di
je short loc_53f86b
loc_53f865:
mov word ptr ds:[unk_b736d2], ax
loc_53f86b:
cmp word ptr [esi + 014h], di
jne short loc_53f877
cmp word ptr [edx + 014h], di
je short loc_53f87d
loc_53f877:
mov word ptr ds:[unk_b736d4], ax
loc_53f87d:
cmp word ptr [esi + 016h], di
jne short loc_53f889
cmp word ptr [edx + 016h], di
je short loc_53f88f
loc_53f889:
mov word ptr ds:[unk_b736d6], ax
loc_53f88f:
cmp word ptr ds:[unk_b736d0], di
jne short loc_53f89d
cmp bx, di
jge short loc_53f8c0
loc_53f89d:
cmp word ptr ds:[unk_b736d2], di
jne short loc_53f8ab
cmp bx, di
jle short loc_53f8c0
loc_53f8ab:
mov word ptr ds:[unk_b736d0], di
mov word ptr ds:[unk_b736d2], di
mov word ptr ds:[unk_b736c2], di
loc_53f8c0:
cmp word ptr ds:[unk_b736d4], di
pop ebx
jne short loc_53f8cf
cmp bp, di
jge short loc_53f8f2
loc_53f8cf:
cmp word ptr ds:[unk_b736d6], di
jne short loc_53f8dd
cmp bp, di
jle short loc_53f8f2
loc_53f8dd:
mov word ptr ds:[unk_b736d4], di
mov word ptr ds:[unk_b736d6], di
mov word ptr ds:[unk_b736c0], di
loc_53f8f2:
mov eax, dword ptr [esp + 010h]
mov ecx, 0Ch
mov esi, offset unk_b736c0
mov edi, eax
rep movsd
pop edi
pop esi
pop ebp
ret 0Ch
db 090h,090h,090h,090h,090h,090h
.text ends
end
